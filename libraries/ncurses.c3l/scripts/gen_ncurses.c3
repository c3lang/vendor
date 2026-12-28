module gen_ncurses;
import std::io;
import std::io::file;
import std::collections::list;
import std::collections::map;

const String HEADER_PATH = "/usr/include/curses.h";

struct Param {
    String type;
    String name;
}

struct FuncInfo {
    String ret_type;
    List{Param} params;
}

fn bool is_c3_keyword(String s) {
    String[] keywords = {
        "fn", "var", "const", "typeid", "any", "fault", "interface",
        "module", "import", "extern", "typedef", "alias", "distinct",
        "struct", "union", "enum", "bitstruct", "macro", "defer",
        "foreach", "nextcase", "assert", "asm", "inline", "in", "out", "inout"
    };
    foreach (kw : keywords) {
        if (s == kw) return true;
    }
    return false;
}

fn bool is_c_type_token(String s) {
    String[] tokens = {
        "int", "char", "short", "long", "void", "bool", "_Bool",
        "signed", "unsigned", "const", "volatile", "restrict", "struct",
        "WINDOW", "SCREEN", "PANEL", "MENU", "ITEM", "FORM", "FIELD", "FIELDTYPE",
		"chtype", "attr_t", "mmask_t", "MEVENT",
        "size_t", "ssize_t", "wchar_t", "wint_t", "FILE"
    };
    foreach (t : tokens) {
        if (s == t) return true;
    }
    return false;
}

fn String map_base_type(String base, int* ptr_count) {
    if (base == "void") return "void";
    if (base == "bool" || base == "_Bool") return "bool";
    // ZString for single-pointer char* (per c3lang/vendor guidelines)
    if (base == "char" && *ptr_count == 1) {
        *ptr_count = 0;
        return "ZString";
    }
    if (base == "char" || base == "unsigned char") return "char";
    if (base == "signed char") return "ichar";
	
    // C ABI integer types for maximum cross-platform compatibility
    if (base == "short" || base == "short int") return "CShort";
    if (base == "unsigned short" || base == "unsigned short int") return "CUShort";
    if (base == "int") return "CInt";
    if (base == "unsigned" || base == "unsigned int") return "CUInt";
    if (base == "long" || base == "long int") return "CLong";
    if (base == "unsigned long" || base == "unsigned long int") return "CULong";

    if (base == "size_t") return "usz";
    if (base == "ssize_t") return "isz";
    if (base == "wchar_t") return "CInt";
    if (base == "wint_t") return "CUInt";
    if (base == "FILE") return "void";
    if (base == "WINDOW") return "Window";
    if (base == "SCREEN") return "Screen";
    if (base == "MEVENT") return "Mevent";
    if (base == "PANEL") return "Panel";
    if (base == "MENU") return "Menu";
    if (base == "ITEM") return "Item";
    if (base == "FORM") return "Form";
    if (base == "FIELD") return "Field";
    if (base == "FIELDTYPE") return "FieldType";
    if (base == "chtype") return "Chtype";
    if (base == "attr_t") return "AttrT";
    if (base == "mmask_t") return "MmaskT";
    if (base == "NCURSES_OUTC") return "NcursesOutc";
    if (base == "NCURSES_WINDOW_CB") return "NcursesWindowCb";
    if (base == "NCURSES_SCREEN_CB") return "NcursesScreenCb";

    if (*ptr_count > 0) *ptr_count = *ptr_count - 1;
    return "void*";
}

fn String map_c_type(String raw) {
    String s = raw.trim();
    int ptr_count = 0;
    DString base_buf;
    base_buf.tinit();

    usz i = 0;
    while (i < s.len) {
        char c = s[i];
        if (c == '*') {
            ptr_count++;
            i++;
            continue;
        }
        if (c == ' ' || c == '\t' || c == '\n' || c == '\r') {
            i++;
            continue;
        }
        usz start = i;
        while (i < s.len && s[i] != ' ' && s[i] != '\t' && s[i] != '\n' && s[i] != '\r' && s[i] != '*') {
            i++;
        }
        String tok = s[start .. i - 1];
        if (tok == "const" || tok == "volatile" || tok == "restrict" || tok == "struct") {
            continue;
        }
        if (base_buf.len() > 0) base_buf.append_char(' ');
        base_buf.append(tok);
    }

    String mapped = map_base_type(base_buf.str_view(), &ptr_count);
    DString res;
    res.tinit();
    res.append(mapped);
    for (int p = 0; p < ptr_count; p++) {
        res.append_char('*');
    }
    return res.str_view();
}

fn String strip_attrs(String text) {
    DString out;
    out.tinit();
    usz i = 0;
    while (i < text.len) {
        if (i + 13 <= text.len && text[i .. i + 12] == "__attribute__") {
            i += 13;
            while (i < text.len && (text[i] == ' ' || text[i] == '\t')) i++;
            if (i < text.len && text[i] == '(') {
                int depth = 0;
                while (i < text.len) {
                    if (text[i] == '(') {
                        depth++;
                    } else if (text[i] == ')') {
                        depth--;
                        if (depth == 0) {
                            i++;
                            break;
                        }
                    }
                    i++;
                }
            }
            continue;
        }
        out.append_char(text[i]);
        i++;
    }
    return out.str_view();
}

fn String normalize_ws(String s) {
    DString out;
    out.tinit();
    bool in_ws = false;
    foreach (c : s) {
        if (c == ' ' || c == '\t' || c == '\n' || c == '\r') {
            if (!in_ws && out.len() > 0) {
                out.append_char(' ');
                in_ws = true;
            }
        } else {
            out.append_char(c);
            in_ws = false;
        }
    }
    String res = out.str_view();
    if (res.len > 0 && res[res.len - 1] == ' ') {
        return res[0 .. res.len - 2];
    }
    return res;
}

fn bool is_ident_char(char c) {
    return (c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z') || (c >= '0' && c <= '9') || c == '_';
}

fn List{Param} parse_params(String raw_params) {
    List{Param} list;
    list.tinit();
    String p_all = raw_params.trim();
    if (p_all.len == 0 || p_all == "void") return list;

    String[] parts = p_all.tsplit(",");
    foreach (int idx, part : parts) {
        String p = part.trim();
        if (p == "..." || p.starts_with("va_list") || p.starts_with("__builtin_va_list") || p.starts_with("__gnuc_va_list")) {
            list.push({ "...", "" });
            continue;
        }

        bool is_array = false;
        if (p.ends_with("[]")) {
            p = p[0 .. p.len - 3].trim();
            is_array = true;
        }

        usz end = p.len;
        usz start = end;
        while (start > 0 && is_ident_char(p[start - 1])) {
            start--;
        }

        String raw_type = p;
        String ident = string::tformat("arg%d", idx);

        if (start < end && start > 0) {
            String candidate = p[start .. end - 1];
            if (!is_c_type_token(candidate)) {
                raw_type = p[0 .. start - 1].trim();
                ident = is_c3_keyword(candidate) ? string::tformat("%s_", candidate) : candidate;
            }
        }

        String c3_type = map_c_type(raw_type);
        if (is_array) c3_type = string::tformat("%s*", c3_type);
        list.push({ c3_type, ident });
    }
    return list;
}

fn String format_params(List{Param} params) {
    DString out;
    out.tinit();
    foreach (usz i, p : params) {
        if (i > 0) out.append(", ");
        if (p.type == "...") {
            out.append("...");
        } else {
            out.appendf("%s %s", p.type, p.name);
        }
    }
    return out.str_view();
}

fn bool is_valid_number_literal(String val) {
    if (val.len == 0) return false;
    if (val.starts_with("0x") || val.starts_with("0X")) {
        if (val.len <= 2) return false;
        for (usz i = 2; i < val.len; i++) {
            char c = val[i];
            bool hex = (c >= '0' && c <= '9') || (c >= 'a' && c <= 'f') || (c >= 'A' && c <= 'F');
            if (!hex) return false;
        }
        return true;
    }
    for (usz i = 0; i < val.len; i++) {
        if (val[i] < '0' || val[i] > '9') return false;
    }
    return true;
}

fn void extract_defines(String header_content, DString* out, HashMap{String, bool}* seen) {
    String[] lines = header_content.tsplit("\n");
    foreach (raw_line : lines) {
        String line = raw_line.trim();
        if (!line.starts_with("#")) continue;
        line = line[1 ..].trim();
        if (!line.starts_with("define")) continue;
        line = line[6 ..].trim();

        usz i = 0;
        while (i < line.len && is_ident_char(line[i])) i++;
        if (i == 0 || i >= line.len) continue;
        if (line[i] == '(') continue;

        String name = line[0 .. i - 1];
        if (name[0] < 'A' || name[0] > 'Z') continue;
        if (name.starts_with("NCURSES_") || name.starts_with("GCC_") || name == "TRUE" || name == "FALSE") continue;
        if ((*seen).has_key(name)) continue;

        String rest = line[i ..].trim();
        if (try comment_pos = rest.index_of("/*")) {
            rest = rest[0 .. comment_pos - 1].trim();
        }
        if (rest == "(-1)") rest = "-1";

        if (rest == "-1" || is_valid_number_literal(rest)) {
            (*seen).set(name, true);
            if (rest.len > 1 && rest[0] == '0' && rest[1] >= '0' && rest[1] <= '7') {
                out.appendf("const int %s = 0o%s;\n", name, rest[1 ..]);
            } else {
                out.appendf("const int %s = %s;\n", name, rest);
            }
            continue;
        }

        if (rest.starts_with("(KEY_MAX") && rest.ends_with(")")) {
            (*seen).set(name, true);
            out.appendf("const int %s = %s;\n", name, rest[1 .. rest.len - 2].trim());
        }
    }
}

fn bool should_skip_extern(String func_name) {
    // 1. Explicit exceptions of stdio.h / stdlib.h / wchar.h
    String[] exact_skips = {
        // stdio.h
        "remove", "rename", "renameat", "fclose", "tmpfile", "tmpnam", "tmpnam_r", "tempnam",
        "fflush", "fflush_unlocked", "fopen", "freopen", "fdopen", "fopencookie", "fmemopen",
        "open_memstream", "setbuf", "setvbuf", "setbuffer", "setlinebuf",
        "fprintf", "printf", "sprintf", "vfprintf", "vprintf", "vsprintf",
        "snprintf", "vsnprintf", "vasprintf", "asprintf", "vdprintf", "dprintf",
        "fscanf", "scanf", "sscanf", "vfscanf", "vscanf", "vsscanf",
        "getc", "getc_unlocked", "getchar", "getchar_unlocked",
        "putc", "putc_unlocked", "putchar", "putchar_unlocked",
        "getw", "putw", "getdelim", "getline", "puts", "ungetc",
        "fread", "fread_unlocked", "fwrite", "fwrite_unlocked",
        "fseek", "ftell", "rewind", "fseeko", "ftello", "fsetpos", "fgetpos",
        "clearerr", "feof", "ferror", "clearerr_unlocked", "feof_unlocked", "ferror_unlocked",
        "perror", "fileno", "fileno_unlocked", "pclose", "popen", "ctermid",
        "flockfile", "ftrylockfile", "funlockfile",
        // wchar.h
        "getwchar", "putwchar", "open_wmemstream", "btowc", "wctob",
        "wprintf", "wscanf", "vwprintf", "vwscanf"
    };
    foreach (s : exact_skips) {
        if (func_name == s) return true;
    }

    String[] prefix_skips = {
        "wcs", "wmem", "mbs", "mbr", "wcr", "wcp",
        "fw", "sw", "vfw", "vsw", "vw", "fget", "fput", "putwc", "getwc", "ungetwc"
    };
    String[] keeps = { "vwprintw", "vw_printw", "vwscanw", "vw_scanw" };

    foreach (k : keeps) {
        if (func_name == k) return false;
    }
    foreach (p : prefix_skips) {
        if (func_name.starts_with(p)) return true;
    }
    if (func_name == "wprintf" || func_name == "wscanf" || func_name == "vwprintf" || func_name == "vwscanf") {
        return true;
    }

    return false;
}

fn String get_variadic_override(String func_name) {
    if (func_name == "printw") return "extern fn CInt printw(ZString fmt, ...);";
    if (func_name == "wprintw") return "extern fn CInt wprintw(Window* win, ZString fmt, ...);";
    if (func_name == "mvprintw") return "extern fn CInt mvprintw(CInt y, CInt x, ZString fmt, ...);";
    if (func_name == "mvwprintw") return "extern fn CInt mvwprintw(Window* win, CInt y, CInt x, ZString fmt, ...);";
    if (func_name == "scanw") return "extern fn CInt scanw(ZString fmt, ...);";
    if (func_name == "wscanw") return "extern fn CInt wscanw(Window* win, ZString fmt, ...);";
    if (func_name == "mvscanw") return "extern fn CInt mvscanw(CInt y, CInt x, ZString fmt, ...);";
    if (func_name == "mvwscanw") return "extern fn CInt mvwscanw(Window* win, CInt y, CInt x, ZString fmt, ...);";
    return "";
}

fn void generate_type_methods(
    HashMap{String, FuncInfo}* funcs,
    DString* out,
    String target_type,   // например, "Window*" или "Screen*"
    String type_name,     // например, "Window" или "Screen"
    String strip_prefix,  // "w" для Window (wrefresh -> refresh), "" для Screen
    bool gen_mv           // true только для Window (генерирует mv*)
)
{
    HashMap{String, bool} created;
    created.tinit();

    (*funcs).@each(; String fn_name, FuncInfo info) {
        bool has_variadic = false;
        foreach (p : info.params) {
            if (p.type == "...") has_variadic = true;
        }

        if (info.params.len() > 0 && info.params[0].type == target_type && !has_variadic) {
			String method_name = fn_name;
            if (type_name == "Screen" && method_name.ends_with("_sp") && method_name.len > 3) {
                method_name = method_name[0 .. method_name.len - 4];
            } else if (type_name == "Window") {
                if (strip_prefix.len > 0 && fn_name.starts_with(strip_prefix) &&
                    fn_name.len > strip_prefix.len + 1 && (*funcs).has_key(fn_name[strip_prefix.len ..]))
                {
                    method_name = fn_name[strip_prefix.len ..];
                }
            } else if (strip_prefix.len > 0) {
                String pfx_under = string::tformat("%s_", strip_prefix);       // "menu_"
                String set_pfx   = string::tformat("set_%s_", strip_prefix);   // "set_menu_"
                String sfx_under = string::tformat("_%s", strip_prefix);       // "_menu"

                if (method_name.starts_with(pfx_under) && method_name.len > pfx_under.len) {
                    method_name = method_name[pfx_under.len ..];
                } else if (method_name.starts_with(set_pfx) && method_name.len > set_pfx.len) {
                    method_name = string::tformat("set_%s", method_name[set_pfx.len ..]);
                } else if (method_name.ends_with(sfx_under) && method_name.len > sfx_under.len) {
                    method_name = method_name[0 .. method_name.len - sfx_under.len - 1];
                }
            }

            if (is_c3_keyword(method_name)) {
                method_name = string::tformat("%s_", method_name);
            }


            DString decl;
            DString call;
            decl.tinit();
            call.tinit();

            for (sz i = 1; i < info.params.len(); i++) {
                if (i > 1) {
                    decl.append(", ");
                    call.append(", ");
                }
                decl.appendf("%s %s", info.params[i].type, info.params[i].name);
                call.append(info.params[i].name);
            }

            if (!created.has_key(method_name)) {
                created.set(method_name, true);
                if (decl.len() > 0) {
                    out.appendf("fn %s %s.%s(%s self, %s) @inline => %s(self, %s);\n",
                        info.ret_type, type_name, method_name, target_type, decl.str_view(), fn_name, call.str_view());
                } else {
                    out.appendf("fn %s %s.%s(%s self) @inline => %s(self);\n",
                        info.ret_type, type_name, method_name, target_type, fn_name);
                }
            }

            if (gen_mv && strip_prefix.len > 0 && fn_name.starts_with(strip_prefix) &&
                fn_name.len > strip_prefix.len + 1 &&
                (info.ret_type == "CInt" || info.ret_type == "Chtype" || info.ret_type == "CUInt"))
            {
                String mv_method = string::tformat("mv%s", method_name);
                if (!created.has_key(mv_method)) {
                    created.set(mv_method, true);
                    String err_val = info.ret_type == "CInt" ? "ERR" : string::tformat("(%s)ERR", info.ret_type);
                    if (decl.len() > 0) {
                        out.appendf("fn %s %s.%s(%s self, int y, int x, %s) @inline { if (wmove(self, y, x) == ERR) return %s; return %s(self, %s); }\n",
                            info.ret_type, type_name, mv_method, target_type, decl.str_view(), err_val, fn_name, call.str_view());
                    } else {
                        out.appendf("fn %s %s.%s(%s self, int y, int x) @inline { if (wmove(self, y, x) == ERR) return %s; return %s(self); }\n",
                            info.ret_type, type_name, mv_method, target_type, err_val, fn_name);
                    }
                }
            }
        }
    };
}

fn void generate_macro_wrappers(HashMap{String, FuncInfo}* funcs, DString* out) {
    out.append("module ncurses;\n\n");
    out.append("// 1. Text attributes (A_*)\n");
    out.append("const int NCURSES_ATTR_SHIFT = 8;\n\n");
    out.append("fn int ncurses_bits(uint mask, int shift) @inline\n{\n    return (int)(mask << (shift + NCURSES_ATTR_SHIFT));\n}\n\n");
    out.append("fn int color_pair(short n) @inline\n{\n    return ncurses_bits((uint)n, 0) & 0xff00;\n}\n\n");
    out.append("const int A_NORMAL     = 0;\n");
    out.append("const int A_ATTRIBUTES = ~0xff;\n");
    out.append("const int A_CHARTEXT   = 0xff;\n");
    out.append("const int A_COLOR      = 0xff00;\n");
    out.append("const int A_STANDOUT   = 1 << 16;\n");
    out.append("const int A_UNDERLINE  = 1 << 17;\n");
    out.append("const int A_REVERSE    = 1 << 18;\n");
    out.append("const int A_BLINK      = 1 << 19;\n");
    out.append("const int A_DIM        = 1 << 20;\n");
    out.append("const int A_BOLD       = 1 << 21;\n");
    out.append("const int A_ALTCHARSET = 1 << 22;\n");
    out.append("const int A_INVIS      = 1 << 23;\n");
    out.append("const int A_PROTECT    = 1 << 24;\n\n");

    out.append("// 2. Window coordinates and dimensions (get*yx)\n");
    out.append("fn void get_yx(Window* win, int* y, int* x) @inline { *y = getcury(win); *x = getcurx(win); }\n");
    out.append("fn void get_max_yx(Window* win, int* y, int* x) @inline { *y = getmaxy(win); *x = getmaxx(win); }\n");
    out.append("fn void get_beg_yx(Window* win, int* y, int* x) @inline { *y = getbegy(win); *x = getbegx(win); }\n");
    out.append("fn void get_par_yx(Window* win, int* y, int* x) @inline { *y = getpary(win); *x = getparx(win); }\n\n");

    out.append("// 3. Auto-generated mvw* and mv* wrappers\n");

    (*funcs).@each(; String w_name, FuncInfo info) {
        bool has_variadic = false;
        foreach (p : info.params) {
            if (p.type == "...") has_variadic = true;
        }
        if (w_name.starts_with("w") && w_name.len >= 3 &&
            info.params.len() > 0 && info.params[0].type == "Window*" &&
            !has_variadic &&
            (info.ret_type == "CInt" || info.ret_type == "Chtype" || info.ret_type == "CUInt"))
        {

			foreach (p : info.params) {
				if (p.type == "...") return;
			}

			if (info.ret_type != "CInt" && info.ret_type != "Chtype" && info.ret_type != "CUInt") return;

			String base_name = w_name[1 ..];
			String mvw_name = string::tformat("mvw%s", base_name);
			String mv_name = string::tformat("mv%s", base_name);

			DString rest_decl;
			DString rest_call;
			rest_decl.tinit();
			rest_call.tinit();

			for (sz i = 1; i < info.params.len(); i++) {
				if (i > 1) {
					rest_decl.append(", ");
					rest_call.append(", ");
				}
				rest_decl.appendf("%s %s", info.params[i].type, info.params[i].name);
				rest_call.append(info.params[i].name);
			}

			String err_val = info.ret_type == "CInt" ? "ERR" : string::tformat("(%s)ERR", info.ret_type);

			if (!funcs.has_key(mvw_name)) {
				if (rest_decl.len() > 0) {
					out.appendf("fn %s %s(Window* win, int y, int x, %s) @inline\n{\n", info.ret_type, mvw_name, rest_decl.str_view());
					out.appendf("    if (wmove(win, y, x) == ERR) return %s;\n", err_val);
					out.appendf("    return %s(win, %s);\n}\n\n", w_name, rest_call.str_view());
				} else {
					out.appendf("fn %s %s(Window* win, int y, int x) @inline\n{\n", info.ret_type, mvw_name);
					out.appendf("    if (wmove(win, y, x) == ERR) return %s;\n", err_val);
					out.appendf("    return %s(win);\n}\n\n", w_name);
				}
			}

			if (funcs.has_key(base_name) && !funcs.has_key(mv_name)) {
				if (rest_decl.len() > 0) {
					out.appendf("fn %s %s(int y, int x, %s) @inline\n{\n", info.ret_type, mv_name, rest_decl.str_view());
					out.appendf("    if (move(y, x) == ERR) return %s;\n", err_val);
					out.appendf("    return %s(%s);\n}\n\n", base_name, rest_call.str_view());
				} else {
					out.appendf("fn %s %s(int y, int x) @inline\n{\n", info.ret_type, mv_name);
					out.appendf("    if (move(y, x) == ERR) return %s;\n", err_val);
					out.appendf("    return %s();\n}\n\n", base_name);
				}
			}
		}
    };

    out.append("// 4. Box-drawing characters (ACS_*)\n");
    out.append("extern Chtype* acs_map;\n");

    String[2][] acs = {
        { "ulcorner", "l" }, { "llcorner", "m" }, { "urcorner", "k" }, { "lrcorner", "j" },
        { "ltee", "t" },     { "rtee", "u" },     { "btee", "v" },     { "ttee", "w" },
        { "hline", "q" },    { "vline", "x" },    { "plus", "n" },     { "s1", "o" },
        { "s9", "s" },       { "diamond", "`" },  { "ckboard", "a" },  { "degree", "f" },
        { "plminus", "g" },  { "bullet", "~" },   { "larrow", "," },   { "rarrow", "+" },
        { "darrow", "." },   { "uarrow", "-" },   { "board", "h" },    { "lantern", "i" },
        { "block", "0" }
    };

    foreach (pair : acs) {
        out.appendf("fn Chtype acs_%s() @inline { return acs_map['%s']; }\n", pair[0], pair[1]);
    }
	    out.append("\n// 5. Idiomatic C3 methods on Window*\n");
	out.append("extern fn CInt Window.printw(Window* self, ZString fmt, ...) @cname(\"wprintw\");\n");
	out.append("extern fn CInt Window.mvprintw(Window* self, CInt y, CInt x, ZString fmt, ...) @cname(\"mvwprintw\");\n");
	out.append("extern fn CInt Window.scanw(Window* self, ZString fmt, ...) @cname(\"wscanw\");\n");
	out.append("extern fn CInt Window.mvscanw(Window* self, CInt y, CInt x, ZString fmt, ...) @cname(\"mvwscanw\");\n\n");

    generate_type_methods(funcs, out, "Window*", "Window", "w", true);

    out.append("\n// 6. Idiomatic C3 methods on Screen*\n");
    generate_type_methods(funcs, out, "Screen*", "Screen", "", false);
	
	out.append("\n// 7. Idiomatic methods on Panel*\n");
	generate_type_methods(funcs, out, "Panel*", "Panel", "panel", false);
	
	out.append("\n// 8. Idiomatic methods on Menu*\n");
	generate_type_methods(funcs, out, "Menu*",  "Menu",  "menu", false);
	
	out.append("\n// 9. Idiomatic methods on Item*\n");
	generate_type_methods(funcs, out, "Item*",  "Item",  "item", false);
	
	out.append("\n// 10. Idiomatic methods on Form*\n");
	generate_type_methods(funcs, out, "Form*",  "Form",  "form", false);
	
	out.append("\n// 11. Idiomatic methods on Field*\n");
	generate_type_methods(funcs, out, "Field*", "Field", "field", false);
}

extern fn int system(char* command);
fn bool is_allowed_global_var(String var_name) {
    String[] allowed = {
        "curscr", "newscr", "stdscr", "ttytype",
        "COLORS", "COLOR_PAIRS", "COLS", "ESCDELAY", "LINES", "TABSIZE",
        "acs_map",
        "TYPE_ALPHA", "TYPE_ALNUM", "TYPE_ENUM", "TYPE_INTEGER",
        "TYPE_NUMERIC", "TYPE_REGEXP", "TYPE_IPV4"
    };
    foreach (a : allowed) {
        if (var_name == a) return true;
    }
    return false;
}

fn int main(String[] args) {
    String out_dir = ".";
    if (file::is_file("../manifest.json")) {
        out_dir = "..";
    }

    String tmp_pre = "/tmp/ncurses_preprocessed.h";
	String cmd = string::tformat(
		"printf '#include <curses.h>\\n#include <panel.h>\\n#include <menu.h>\\n#include <form.h>\\n' | gcc -E -P -D_XOPEN_SOURCE_EXTENDED - -o %s",
		tmp_pre
	);

    if (system(cmd.zstr_tcopy()) != 0) {
        io::eprintn("Error: failed to run gcc preprocessor on /usr/include/curses.h");
        return 1;
    }

    char[]? pre_bytes = file::load_temp(tmp_pre);
    if (catch err = pre_bytes) {
        io::eprintfn("Error reading preprocessed file: %s", err);
        return 1;
    }

    String cleaned = strip_attrs((String)pre_bytes);
    String[] statements = cleaned.tsplit(";");

    DString c3i;
    c3i.tinit();
    c3i.append("module ncurses;\n\n");
    c3i.append("// Core ncurses types\n");
    c3i.append("typedef Window = void;\n");
    c3i.append("typedef Screen = void;\n");
	c3i.append("typedef Panel = void;\n");
	c3i.append("typedef Menu = void;\n");
	c3i.append("typedef Item = void;\n");
	c3i.append("typedef Form = void;\n");
	c3i.append("typedef Field = void;\n");
	c3i.append("typedef FieldType = void;\n\n");

	c3i.append("// Aliases\n");
	c3i.append("alias Chtype = CUInt;\n");
	c3i.append("alias AttrT = CUInt;\n");
	c3i.append("alias MmaskT = CULong;\n\n");

	c3i.append("// Callback types\n");
	c3i.append("alias NcursesOutc = fn CInt(CInt);\n");
	c3i.append("alias NcursesWindowCb = fn CInt(Window*, void*);\n");
	c3i.append("alias NcursesScreenCb = fn CInt(Screen*, void*);\n\n");

	c3i.append("// Mouse event structure\n");
	c3i.append("struct Mevent {\n    CShort id;\n    CInt x, y, z;\n    MmaskT bstate;\n}\n\n");

	c3i.append("// Constants from <curses.h>, <panel.h>, <menu.h>, <form.h>\n");

    String inc_dir = file::is_file("/usr/include/ncursesw/curses.h") ? "/usr/include/ncursesw" : "/usr/include";
    String[] header_names = { "curses.h", "panel.h", "menu.h", "form.h" };

    HashMap{String, bool} seen_defs;
    seen_defs.tinit();

    foreach (h_name : header_names) {
        String h_path = string::tformat("%s/%s", inc_dir, h_name);
        if (try h_bytes = file::load_temp(h_path)) {
            extract_defines((String)h_bytes, &c3i, &seen_defs);
        }
    }
    c3i.append("\n// Global variables and functions from ncurses\n");

    HashMap{String, bool} seen;
    HashMap{String, FuncInfo} parsed_funcs;
    seen.tinit();
    parsed_funcs.tinit();

    usz count = 0;

    foreach (raw_stmt : statements) {
        String stmt = normalize_ws(raw_stmt);
        if (!stmt.starts_with("extern ")) continue;

        String body = stmt[7 ..].trim();

        if (try open_paren = body.index_of("(")) {
            if (try close_paren = body.rindex_of(")")) {
                String before_paren = body[0 .. open_paren - 1].trim();
                String raw_params = body[open_paren + 1 .. close_paren - 1].trim();

                usz name_end = before_paren.len;
                usz name_start = name_end;
                while (name_start > 0 && is_ident_char(before_paren[name_start - 1])) {
                    name_start--;
                }
                if (name_start == 0 || name_start == name_end) continue;

                String func_name = before_paren[name_start .. name_end - 1];
                String raw_ret = before_paren[0 .. name_start - 1].trim();

                if (func_name.starts_with("_") || seen.has_key(func_name)) continue;
				if (should_skip_extern(func_name)) continue;
                seen.set(func_name, true);
                count++;

                String override_line = get_variadic_override(func_name);
                if (override_line.len > 0) {
                    c3i.appendf("%s\n", override_line);
                    continue;
                }

                String c3_ret = map_c_type(raw_ret);
                List{Param} param_list = parse_params(raw_params);
                parsed_funcs.set(func_name, { c3_ret, param_list });
                String c3_params = format_params(param_list);

                if ((func_name[0] >= 'A' && func_name[0] <= 'Z') || is_c3_keyword(func_name)) {
                    c3i.appendf("extern fn %s %s_(%s) @cname(\"%s\");\n", c3_ret, func_name.to_lower_tcopy(), c3_params, func_name);
                } else {
                    c3i.appendf("extern fn %s %s(%s);\n", c3_ret, func_name, c3_params);
                }
            }
        } else {
            if (try idx_bracket = body.index_of("[")) continue;
            usz name_end = body.len;
            usz name_start = name_end;
            while (name_start > 0 && is_ident_char(body[name_start - 1])) {
                name_start--;
            }
            if (name_start == 0 || name_start == name_end) continue;

            String var_name = body[name_start .. name_end - 1];
			if (!is_allowed_global_var(var_name)) continue;
            String raw_type = body[0 .. name_start - 1].trim();

            if (var_name.starts_with("_") || seen.has_key(var_name)) continue;
            seen.set(var_name, true);
            count++;

            String c3_type = map_c_type(raw_type);
            if (var_name[0] >= 'A' && var_name[0] <= 'Z') {
                c3i.appendf("extern %s %s @cname(\"%s\");\n", c3_type, var_name.to_lower_tcopy(), var_name);
            } else {
                c3i.appendf("extern %s %s;\n", c3_type, var_name);
            }
        }
    }

    DString c3_wrappers;
    c3_wrappers.tinit();
    generate_macro_wrappers(&parsed_funcs, &c3_wrappers);

    String c3i_path = string::tformat("%s/ncurses.c3i", out_dir);
    String c3_path = string::tformat("%s/ncurses.c3", out_dir);

    if (catch err = file::save(c3i_path, c3i.str_view())) {
        io::eprintfn("Error saving %s: %s", c3i_path, err);
        return 1;
    }
    if (catch err = file::save(c3_path, c3_wrappers.str_view())) {
        io::eprintfn("Error saving %s: %s", c3_path, err);
        return 1;
    }

    io::printfn("Done! Generated %d symbols in %s and macro wrappers in %s.", count, c3i_path, c3_path);
    return 0;
}