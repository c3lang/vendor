module ncurses;

// 1. Text attributes (A_*)
const int NCURSES_ATTR_SHIFT = 8;

fn int ncurses_bits(uint mask, int shift) @inline
{
    return (int)(mask << (shift + NCURSES_ATTR_SHIFT));
}

fn int color_pair(short n) @inline
{
    return ncurses_bits((uint)n, 0) & 0xff00;
}

const int A_NORMAL     = 0;
const int A_ATTRIBUTES = ~0xff;
const int A_CHARTEXT   = 0xff;
const int A_COLOR      = 0xff00;
const int A_STANDOUT   = 1 << 16;
const int A_UNDERLINE  = 1 << 17;
const int A_REVERSE    = 1 << 18;
const int A_BLINK      = 1 << 19;
const int A_DIM        = 1 << 20;
const int A_BOLD       = 1 << 21;
const int A_ALTCHARSET = 1 << 22;
const int A_INVIS      = 1 << 23;
const int A_PROTECT    = 1 << 24;

// 2. Window coordinates and dimensions (get*yx)
fn void get_yx(Window* win, int* y, int* x) @inline { *y = getcury(win); *x = getcurx(win); }
fn void get_max_yx(Window* win, int* y, int* x) @inline { *y = getmaxy(win); *x = getmaxx(win); }
fn void get_beg_yx(Window* win, int* y, int* x) @inline { *y = getbegy(win); *x = getbegx(win); }
fn void get_par_yx(Window* win, int* y, int* x) @inline { *y = getpary(win); *x = getparx(win); }

// 3. Auto-generated mvw* and mv* wrappers
fn CInt mvwsetscrreg(Window* win, int y, int x, CInt arg1, CInt arg2) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return wsetscrreg(win, arg1, arg2);
}

fn CInt mvsetscrreg(int y, int x, CInt arg1, CInt arg2) @inline
{
    if (move(y, x) == ERR) return ERR;
    return setscrreg(arg1, arg2);
}

fn CInt mvwattron(Window* win, int y, int x, CInt arg1) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return wattron(win, arg1);
}

fn CInt mvattron(int y, int x, CInt arg1) @inline
{
    if (move(y, x) == ERR) return ERR;
    return attron(arg1);
}

fn CInt mvwresize(Window* win, int y, int x, CInt arg1, CInt arg2) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return wresize(win, arg1, arg2);
}

fn CInt mvwechochar(Window* win, int y, int x, Chtype arg1) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return wechochar(win, arg1);
}

fn CInt mvechochar(int y, int x, Chtype arg1) @inline
{
    if (move(y, x) == ERR) return ERR;
    return echochar(arg1);
}

fn CInt mvwtouchln(Window* win, int y, int x, CInt arg1, CInt arg2, CInt arg3) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return wtouchln(win, arg1, arg2, arg3);
}

fn CInt mvwecho_wchar(Window* win, int y, int x, void* arg1) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return wecho_wchar(win, arg1);
}

fn CInt mvecho_wchar(int y, int x, void* arg1) @inline
{
    if (move(y, x) == ERR) return ERR;
    return echo_wchar(arg1);
}

fn CInt mvwredrawln(Window* win, int y, int x, CInt arg1, CInt arg2) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return wredrawln(win, arg1, arg2);
}

fn CInt mvwattr_on(Window* win, int y, int x, AttrT arg1, void* arg2) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return wattr_on(win, arg1, arg2);
}

fn CInt mvattr_on(int y, int x, AttrT arg1, void* arg2) @inline
{
    if (move(y, x) == ERR) return ERR;
    return attr_on(arg1, arg2);
}

fn CInt mvwstandend(Window* win, int y, int x) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return wstandend(win);
}

fn CInt mvstandend(int y, int x) @inline
{
    if (move(y, x) == ERR) return ERR;
    return standend();
}

fn CInt mvwbkgd(Window* win, int y, int x, Chtype arg1) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return wbkgd(win, arg1);
}

fn CInt mvbkgd(int y, int x, Chtype arg1) @inline
{
    if (move(y, x) == ERR) return ERR;
    return bkgd(arg1);
}

fn CInt mvwattr_set(Window* win, int y, int x, AttrT arg1, CShort arg2, void* arg3) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return wattr_set(win, arg1, arg2, arg3);
}

fn CInt mvattr_set(int y, int x, AttrT arg1, CShort arg2, void* arg3) @inline
{
    if (move(y, x) == ERR) return ERR;
    return attr_set(arg1, arg2, arg3);
}

fn CInt mvwclrtoeol(Window* win, int y, int x) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return wclrtoeol(win);
}

fn CInt mvclrtoeol(int y, int x) @inline
{
    if (move(y, x) == ERR) return ERR;
    return clrtoeol();
}

fn CInt mvwinsertln(Window* win, int y, int x) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return winsertln(win);
}

fn CInt mvinsertln(int y, int x) @inline
{
    if (move(y, x) == ERR) return ERR;
    return insertln();
}

fn CInt mvwerase(Window* win, int y, int x) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return werase(win);
}

fn CInt mverase(int y, int x) @inline
{
    if (move(y, x) == ERR) return ERR;
    return erase();
}

fn CInt mvwclear(Window* win, int y, int x) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return wclear(win);
}

fn CInt mvclear(int y, int x) @inline
{
    if (move(y, x) == ERR) return ERR;
    return clear();
}

fn CInt mvwnoutrefresh(Window* win, int y, int x) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return wnoutrefresh(win);
}

fn CInt mvwgetdelay(Window* win, int y, int x) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return wgetdelay(win);
}

fn CInt mvwborder_set(Window* win, int y, int x, void* arg1, void* arg2, void* arg3, void* arg4, void* arg5, void* arg6, void* arg7, void* arg8) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return wborder_set(win, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8);
}

fn CInt mvborder_set(int y, int x, void* arg1, void* arg2, void* arg3, void* arg4, void* arg5, void* arg6, void* arg7, void* arg8) @inline
{
    if (move(y, x) == ERR) return ERR;
    return border_set(arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8);
}

fn CInt mvwgetscrreg(Window* win, int y, int x, CInt* arg1, CInt* arg2) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return wgetscrreg(win, arg1, arg2);
}

fn CInt mvwscrl(Window* win, int y, int x, CInt arg1) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return wscrl(win, arg1);
}

fn CInt mvscrl(int y, int x, CInt arg1) @inline
{
    if (move(y, x) == ERR) return ERR;
    return scrl(arg1);
}

fn CInt mvwclrtobot(Window* win, int y, int x) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return wclrtobot(win);
}

fn CInt mvclrtobot(int y, int x) @inline
{
    if (move(y, x) == ERR) return ERR;
    return clrtobot();
}

fn CInt mvwrefresh(Window* win, int y, int x) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return wrefresh(win);
}

fn CInt mvrefresh(int y, int x) @inline
{
    if (move(y, x) == ERR) return ERR;
    return refresh();
}

fn CInt mvwcolor_set(Window* win, int y, int x, CShort arg1, void* arg2) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return wcolor_set(win, arg1, arg2);
}

fn CInt mvcolor_set(int y, int x, CShort arg1, void* arg2) @inline
{
    if (move(y, x) == ERR) return ERR;
    return color_set(arg1, arg2);
}

fn CInt mvwmove(Window* win, int y, int x, CInt arg1, CInt arg2) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return wmove(win, arg1, arg2);
}

fn CInt mvmove(int y, int x, CInt arg1, CInt arg2) @inline
{
    if (move(y, x) == ERR) return ERR;
    return move(arg1, arg2);
}

fn CInt mvwdeleteln(Window* win, int y, int x) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return wdeleteln(win);
}

fn CInt mvdeleteln(int y, int x) @inline
{
    if (move(y, x) == ERR) return ERR;
    return deleteln();
}

fn CInt mvwattroff(Window* win, int y, int x, CInt arg1) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return wattroff(win, arg1);
}

fn CInt mvattroff(int y, int x, CInt arg1) @inline
{
    if (move(y, x) == ERR) return ERR;
    return attroff(arg1);
}

fn CInt mvwattr_get(Window* win, int y, int x, AttrT* arg1, CShort* arg2, void* arg3) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return wattr_get(win, arg1, arg2, arg3);
}

fn CInt mvattr_get(int y, int x, AttrT* arg1, CShort* arg2, void* arg3) @inline
{
    if (move(y, x) == ERR) return ERR;
    return attr_get(arg1, arg2, arg3);
}

fn CInt mvwbkgrnd(Window* win, int y, int x, void* arg1) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return wbkgrnd(win, arg1);
}

fn CInt mvbkgrnd(int y, int x, void* arg1) @inline
{
    if (move(y, x) == ERR) return ERR;
    return bkgrnd(arg1);
}

fn CInt mvwgetbkgrnd(Window* win, int y, int x, void* arg1) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return wgetbkgrnd(win, arg1);
}

fn CInt mvgetbkgrnd(int y, int x, void* arg1) @inline
{
    if (move(y, x) == ERR) return ERR;
    return getbkgrnd(arg1);
}

fn CInt mvwinsdelln(Window* win, int y, int x, CInt arg1) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return winsdelln(win, arg1);
}

fn CInt mvinsdelln(int y, int x, CInt arg1) @inline
{
    if (move(y, x) == ERR) return ERR;
    return insdelln(arg1);
}

fn CInt mvwattrset(Window* win, int y, int x, CInt arg1) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return wattrset(win, arg1);
}

fn CInt mvattrset(int y, int x, CInt arg1) @inline
{
    if (move(y, x) == ERR) return ERR;
    return attrset(arg1);
}

fn CInt mvwstandout(Window* win, int y, int x) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return wstandout(win);
}

fn CInt mvstandout(int y, int x) @inline
{
    if (move(y, x) == ERR) return ERR;
    return standout();
}

fn CInt mvwattr_off(Window* win, int y, int x, AttrT arg1, void* arg2) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return wattr_off(win, arg1, arg2);
}

fn CInt mvattr_off(int y, int x, AttrT arg1, void* arg2) @inline
{
    if (move(y, x) == ERR) return ERR;
    return attr_off(arg1, arg2);
}

fn CInt mvwborder(Window* win, int y, int x, Chtype arg1, Chtype arg2, Chtype arg3, Chtype arg4, Chtype arg5, Chtype arg6, Chtype arg7, Chtype arg8) @inline
{
    if (wmove(win, y, x) == ERR) return ERR;
    return wborder(win, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8);
}

fn CInt mvborder(int y, int x, Chtype arg1, Chtype arg2, Chtype arg3, Chtype arg4, Chtype arg5, Chtype arg6, Chtype arg7, Chtype arg8) @inline
{
    if (move(y, x) == ERR) return ERR;
    return border(arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8);
}

// 4. Box-drawing characters (ACS_*)
extern Chtype* acs_map;
fn Chtype acs_ulcorner() @inline { return acs_map['l']; }
fn Chtype acs_llcorner() @inline { return acs_map['m']; }
fn Chtype acs_urcorner() @inline { return acs_map['k']; }
fn Chtype acs_lrcorner() @inline { return acs_map['j']; }
fn Chtype acs_ltee() @inline { return acs_map['t']; }
fn Chtype acs_rtee() @inline { return acs_map['u']; }
fn Chtype acs_btee() @inline { return acs_map['v']; }
fn Chtype acs_ttee() @inline { return acs_map['w']; }
fn Chtype acs_hline() @inline { return acs_map['q']; }
fn Chtype acs_vline() @inline { return acs_map['x']; }
fn Chtype acs_plus() @inline { return acs_map['n']; }
fn Chtype acs_s1() @inline { return acs_map['o']; }
fn Chtype acs_s9() @inline { return acs_map['s']; }
fn Chtype acs_diamond() @inline { return acs_map['`']; }
fn Chtype acs_ckboard() @inline { return acs_map['a']; }
fn Chtype acs_degree() @inline { return acs_map['f']; }
fn Chtype acs_plminus() @inline { return acs_map['g']; }
fn Chtype acs_bullet() @inline { return acs_map['~']; }
fn Chtype acs_larrow() @inline { return acs_map[',']; }
fn Chtype acs_rarrow() @inline { return acs_map['+']; }
fn Chtype acs_darrow() @inline { return acs_map['.']; }
fn Chtype acs_uarrow() @inline { return acs_map['-']; }
fn Chtype acs_board() @inline { return acs_map['h']; }
fn Chtype acs_lantern() @inline { return acs_map['i']; }
fn Chtype acs_block() @inline { return acs_map['0']; }

// 5. Idiomatic C3 methods on Window*
extern fn CInt Window.printw(Window* self, ZString fmt, ...) @cname("wprintw");
extern fn CInt Window.mvprintw(Window* self, CInt y, CInt x, ZString fmt, ...) @cname("mvwprintw");
extern fn CInt Window.scanw(Window* self, ZString fmt, ...) @cname("wscanw");
extern fn CInt Window.mvscanw(Window* self, CInt y, CInt x, ZString fmt, ...) @cname("mvwscanw");

fn CInt Window.pecho_wchar(Window* self, void* arg1) @inline => pecho_wchar(self, arg1);
fn CInt Window.mvwaddchnstr(Window* self, CInt arg1, CInt arg2, Chtype* arg3, CInt arg4) @inline => mvwaddchnstr(self, arg1, arg2, arg3, arg4);
fn CInt Window.addstr(Window* self, ZString arg1) @inline => waddstr(self, arg1);
fn CInt Window.mvaddstr(Window* self, int y, int x, ZString arg1) @inline { if (wmove(self, y, x) == ERR) return ERR; return waddstr(self, arg1); }
fn CInt Window.instr(Window* self, ZString arg1) @inline => winstr(self, arg1);
fn CInt Window.mvinstr(Window* self, int y, int x, ZString arg1) @inline { if (wmove(self, y, x) == ERR) return ERR; return winstr(self, arg1); }
fn CInt Window.leaveok(Window* self, bool arg1) @inline => leaveok(self, arg1);
fn CInt Window.pnoutrefresh(Window* self, CInt arg1, CInt arg2, CInt arg3, CInt arg4, CInt arg5, CInt arg6) @inline => pnoutrefresh(self, arg1, arg2, arg3, arg4, arg5, arg6);
fn CInt Window.setscrreg(Window* self, CInt arg1, CInt arg2) @inline => wsetscrreg(self, arg1, arg2);
fn CInt Window.mvsetscrreg(Window* self, int y, int x, CInt arg1, CInt arg2) @inline { if (wmove(self, y, x) == ERR) return ERR; return wsetscrreg(self, arg1, arg2); }
fn CInt Window.getn_wstr(Window* self, CUInt* arg1, CInt arg2) @inline => wgetn_wstr(self, arg1, arg2);
fn CInt Window.mvgetn_wstr(Window* self, int y, int x, CUInt* arg1, CInt arg2) @inline { if (wmove(self, y, x) == ERR) return ERR; return wgetn_wstr(self, arg1, arg2); }
fn CInt Window.scrollok(Window* self, bool arg1) @inline => scrollok(self, arg1);
fn bool Window.mouse_trafo(Window* self, CInt* arg1, CInt* arg2, bool arg3) @inline => wmouse_trafo(self, arg1, arg2, arg3);
fn bool Window.is_pad(Window* self) @inline => is_pad(self);
fn CInt Window.mvwgetn_wstr(Window* self, CInt arg1, CInt arg2, CUInt* arg3, CInt arg4) @inline => mvwgetn_wstr(self, arg1, arg2, arg3, arg4);
fn Chtype Window.getbkgd(Window* self) @inline => getbkgd(self);
fn CInt Window.insstr(Window* self, ZString arg1) @inline => winsstr(self, arg1);
fn CInt Window.mvinsstr(Window* self, int y, int x, ZString arg1) @inline { if (wmove(self, y, x) == ERR) return ERR; return winsstr(self, arg1); }
fn CInt Window.insnstr(Window* self, ZString arg1, CInt arg2) @inline => winsnstr(self, arg1, arg2);
fn CInt Window.mvinsnstr(Window* self, int y, int x, ZString arg1, CInt arg2) @inline { if (wmove(self, y, x) == ERR) return ERR; return winsnstr(self, arg1, arg2); }
fn CInt Window.attron(Window* self, CInt arg1) @inline => wattron(self, arg1);
fn CInt Window.mvattron(Window* self, int y, int x, CInt arg1) @inline { if (wmove(self, y, x) == ERR) return ERR; return wattron(self, arg1); }
fn CInt Window.wresize(Window* self, CInt arg1, CInt arg2) @inline => wresize(self, arg1, arg2);
fn CInt Window.mvwresize(Window* self, int y, int x, CInt arg1, CInt arg2) @inline { if (wmove(self, y, x) == ERR) return ERR; return wresize(self, arg1, arg2); }
fn CInt Window.echochar(Window* self, Chtype arg1) @inline => wechochar(self, arg1);
fn CInt Window.mvechochar(Window* self, int y, int x, Chtype arg1) @inline { if (wmove(self, y, x) == ERR) return ERR; return wechochar(self, arg1); }
fn CInt Window.wtouchln(Window* self, CInt arg1, CInt arg2, CInt arg3) @inline => wtouchln(self, arg1, arg2, arg3);
fn CInt Window.mvwtouchln(Window* self, int y, int x, CInt arg1, CInt arg2, CInt arg3) @inline { if (wmove(self, y, x) == ERR) return ERR; return wtouchln(self, arg1, arg2, arg3); }
fn CInt Window.use_window(Window* self, NcursesWindowCb arg1, void* arg2) @inline => use_window(self, arg1, arg2);
fn CInt Window.inwstr(Window* self, CInt* arg1) @inline => winwstr(self, arg1);
fn CInt Window.mvinwstr(Window* self, int y, int x, CInt* arg1) @inline { if (wmove(self, y, x) == ERR) return ERR; return winwstr(self, arg1); }
fn CInt Window.inchstr(Window* self, Chtype* arg1) @inline => winchstr(self, arg1);
fn CInt Window.mvinchstr(Window* self, int y, int x, Chtype* arg1) @inline { if (wmove(self, y, x) == ERR) return ERR; return winchstr(self, arg1); }
fn CInt Window.echo_wchar(Window* self, void* arg1) @inline => wecho_wchar(self, arg1);
fn CInt Window.mvecho_wchar(Window* self, int y, int x, void* arg1) @inline { if (wmove(self, y, x) == ERR) return ERR; return wecho_wchar(self, arg1); }
fn bool Window.is_subwin(Window* self) @inline => is_subwin(self);
fn Panel* Window.new_panel(Window* self) @inline => new_panel(self);
fn CInt Window.untouchwin(Window* self) @inline => untouchwin(self);
fn void Window.wsyncdown(Window* self) @inline => wsyncdown(self);
fn CInt Window.getnstr(Window* self, ZString arg1, CInt arg2) @inline => wgetnstr(self, arg1, arg2);
fn CInt Window.mvgetnstr(Window* self, int y, int x, ZString arg1, CInt arg2) @inline { if (wmove(self, y, x) == ERR) return ERR; return wgetnstr(self, arg1, arg2); }
fn CInt Window.mvwgetstr(Window* self, CInt arg1, CInt arg2, ZString arg3) @inline => mvwgetstr(self, arg1, arg2, arg3);
fn CInt Window.touchline(Window* self, CInt arg1, CInt arg2) @inline => touchline(self, arg1, arg2);
fn CInt Window.getattrs(Window* self) @inline => getattrs(self);
fn CInt Window.mvwchgat(Window* self, CInt arg1, CInt arg2, CInt arg3, AttrT arg4, CShort arg5, void* arg6) @inline => mvwchgat(self, arg1, arg2, arg3, arg4, arg5, arg6);
fn CInt Window.addch(Window* self, Chtype arg1) @inline => waddch(self, arg1);
fn CInt Window.mvaddch(Window* self, int y, int x, Chtype arg1) @inline { if (wmove(self, y, x) == ERR) return ERR; return waddch(self, arg1); }
fn CInt Window.mvwget_wstr(Window* self, CInt arg1, CInt arg2, CUInt* arg3) @inline => mvwget_wstr(self, arg1, arg2, arg3);
fn CInt Window.redrawwin(Window* self) @inline => redrawwin(self);
fn CInt Window.mvwinchstr(Window* self, CInt arg1, CInt arg2, Chtype* arg3) @inline => mvwinchstr(self, arg1, arg2, arg3);
fn CInt Window.wredrawln(Window* self, CInt arg1, CInt arg2) @inline => wredrawln(self, arg1, arg2);
fn CInt Window.mvwredrawln(Window* self, int y, int x, CInt arg1, CInt arg2) @inline { if (wmove(self, y, x) == ERR) return ERR; return wredrawln(self, arg1, arg2); }
fn CInt Window.intrflush(Window* self, bool arg1) @inline => intrflush(self, arg1);
fn Window* Window.wgetparent(Window* self) @inline => wgetparent(self);
fn CInt Window.mvwin_wch(Window* self, CInt arg1, CInt arg2, void* arg3) @inline => mvwin_wch(self, arg1, arg2, arg3);
fn CInt Window.attr_on(Window* self, AttrT arg1, void* arg2) @inline => wattr_on(self, arg1, arg2);
fn CInt Window.mvattr_on(Window* self, int y, int x, AttrT arg1, void* arg2) @inline { if (wmove(self, y, x) == ERR) return ERR; return wattr_on(self, arg1, arg2); }
fn void Window.bkgdset(Window* self, Chtype arg1) @inline => wbkgdset(self, arg1);
fn CInt Window.standend(Window* self) @inline => wstandend(self);
fn CInt Window.mvstandend(Window* self, int y, int x) @inline { if (wmove(self, y, x) == ERR) return ERR; return wstandend(self); }
fn CInt Window.syncok(Window* self, bool arg1) @inline => syncok(self, arg1);
fn CInt Window.mvwaddwstr(Window* self, CInt arg1, CInt arg2, CInt* arg3) @inline => mvwaddwstr(self, arg1, arg2, arg3);
fn CInt Window.hline_set(Window* self, void* arg1, CInt arg2) @inline => whline_set(self, arg1, arg2);
fn CInt Window.mvhline_set(Window* self, int y, int x, void* arg1, CInt arg2) @inline { if (wmove(self, y, x) == ERR) return ERR; return whline_set(self, arg1, arg2); }
fn CInt Window.mvwaddch(Window* self, CInt arg1, CInt arg2, Chtype arg3) @inline => mvwaddch(self, arg1, arg2, arg3);
fn bool Window.is_syncok(Window* self) @inline => is_syncok(self);
fn CInt Window.bkgd(Window* self, Chtype arg1) @inline => wbkgd(self, arg1);
fn CInt Window.mvbkgd(Window* self, int y, int x, Chtype arg1) @inline { if (wmove(self, y, x) == ERR) return ERR; return wbkgd(self, arg1); }
fn CInt Window.prefresh(Window* self, CInt arg1, CInt arg2, CInt arg3, CInt arg4, CInt arg5, CInt arg6) @inline => prefresh(self, arg1, arg2, arg3, arg4, arg5, arg6);
fn CInt Window.overwrite(Window* self, Window* arg1) @inline => overwrite(self, arg1);
fn void Window.idcok(Window* self, bool arg1) @inline => idcok(self, arg1);
fn CInt Window.copywin(Window* self, Window* arg1, CInt arg2, CInt arg3, CInt arg4, CInt arg5, CInt arg6, CInt arg7, CInt arg8) @inline => copywin(self, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8);
fn CInt Window.mvwaddstr(Window* self, CInt arg1, CInt arg2, ZString arg3) @inline => mvwaddstr(self, arg1, arg2, arg3);
fn CInt Window.attr_set(Window* self, AttrT arg1, CShort arg2, void* arg3) @inline => wattr_set(self, arg1, arg2, arg3);
fn CInt Window.mvattr_set(Window* self, int y, int x, AttrT arg1, CShort arg2, void* arg3) @inline { if (wmove(self, y, x) == ERR) return ERR; return wattr_set(self, arg1, arg2, arg3); }
fn void Window.timeout(Window* self, CInt arg1) @inline => wtimeout(self, arg1);
fn Window* Window.subwin(Window* self, CInt arg1, CInt arg2, CInt arg3, CInt arg4) @inline => subwin(self, arg1, arg2, arg3, arg4);
fn bool Window.is_notimeout(Window* self) @inline => is_notimeout(self);
fn CInt Window.get_wch(Window* self, CUInt* arg1) @inline => wget_wch(self, arg1);
fn CInt Window.mvget_wch(Window* self, int y, int x, CUInt* arg1) @inline { if (wmove(self, y, x) == ERR) return ERR; return wget_wch(self, arg1); }
fn CInt Window.mvwin(Window* self, CInt arg1, CInt arg2) @inline => mvwin(self, arg1, arg2);
fn CInt Window.mvwinsch(Window* self, CInt arg1, CInt arg2, Chtype arg3) @inline => mvwinsch(self, arg1, arg2, arg3);
fn CInt Window.getbegx(Window* self) @inline => getbegx(self);
fn CInt Window.clrtoeol(Window* self) @inline => wclrtoeol(self);
fn CInt Window.mvclrtoeol(Window* self, int y, int x) @inline { if (wmove(self, y, x) == ERR) return ERR; return wclrtoeol(self); }
fn bool Window.is_nodelay(Window* self) @inline => is_nodelay(self);
fn CInt Window.mvderwin(Window* self, CInt arg1, CInt arg2) @inline => mvderwin(self, arg1, arg2);
fn CInt Window.add_wchnstr(Window* self, void* arg1, CInt arg2) @inline => wadd_wchnstr(self, arg1, arg2);
fn CInt Window.mvadd_wchnstr(Window* self, int y, int x, void* arg1, CInt arg2) @inline { if (wmove(self, y, x) == ERR) return ERR; return wadd_wchnstr(self, arg1, arg2); }
fn CInt Window.mvwgetch(Window* self, CInt arg1, CInt arg2) @inline => mvwgetch(self, arg1, arg2);
fn bool Window.is_linetouched(Window* self, CInt arg1) @inline => is_linetouched(self, arg1);
fn CInt Window.insertln(Window* self) @inline => winsertln(self);
fn CInt Window.mvinsertln(Window* self, int y, int x) @inline { if (wmove(self, y, x) == ERR) return ERR; return winsertln(self); }
fn bool Window.is_keypad(Window* self) @inline => is_keypad(self);
fn CInt Window.box_set(Window* self, void* arg1, void* arg2) @inline => box_set(self, arg1, arg2);
fn CInt Window.erase(Window* self) @inline => werase(self);
fn CInt Window.mverase(Window* self, int y, int x) @inline { if (wmove(self, y, x) == ERR) return ERR; return werase(self); }
fn Window* Window.subpad(Window* self, CInt arg1, CInt arg2, CInt arg3, CInt arg4) @inline => subpad(self, arg1, arg2, arg3, arg4);
fn CInt Window.mvwinstr(Window* self, CInt arg1, CInt arg2, ZString arg3) @inline => mvwinstr(self, arg1, arg2, arg3);
fn CInt Window.mvwvline(Window* self, CInt arg1, CInt arg2, Chtype arg3, CInt arg4) @inline => mvwvline(self, arg1, arg2, arg3, arg4);
fn CInt Window.getbegy(Window* self) @inline => getbegy(self);
fn CInt Window.vline_set(Window* self, void* arg1, CInt arg2) @inline => wvline_set(self, arg1, arg2);
fn CInt Window.mvvline_set(Window* self, int y, int x, void* arg1, CInt arg2) @inline { if (wmove(self, y, x) == ERR) return ERR; return wvline_set(self, arg1, arg2); }
fn CInt Window.clear(Window* self) @inline => wclear(self);
fn CInt Window.mvclear(Window* self, int y, int x) @inline { if (wmove(self, y, x) == ERR) return ERR; return wclear(self); }
fn void Window.immedok(Window* self, bool arg1) @inline => immedok(self, arg1);
fn CInt Window.add_wch(Window* self, void* arg1) @inline => wadd_wch(self, arg1);
fn CInt Window.mvadd_wch(Window* self, int y, int x, void* arg1) @inline { if (wmove(self, y, x) == ERR) return ERR; return wadd_wch(self, arg1); }
fn bool Window.wenclose(Window* self, CInt arg1, CInt arg2) @inline => wenclose(self, arg1, arg2);
fn CInt Window.scroll(Window* self) @inline => scroll(self);
fn Window* Window.dupwin(Window* self) @inline => dupwin(self);
fn CInt Window.delwin(Window* self) @inline => delwin(self);
fn CInt Window.getparx(Window* self) @inline => getparx(self);
fn Window* Window.derwin(Window* self, CInt arg1, CInt arg2, CInt arg3, CInt arg4) @inline => derwin(self, arg1, arg2, arg3, arg4);
fn CInt Window.wnoutrefresh(Window* self) @inline => wnoutrefresh(self);
fn CInt Window.mvwnoutrefresh(Window* self, int y, int x) @inline { if (wmove(self, y, x) == ERR) return ERR; return wnoutrefresh(self); }
fn CInt Window.delch(Window* self) @inline => wdelch(self);
fn CInt Window.mvdelch(Window* self, int y, int x) @inline { if (wmove(self, y, x) == ERR) return ERR; return wdelch(self); }
fn CInt Window.ins_nwstr(Window* self, CInt* arg1, CInt arg2) @inline => wins_nwstr(self, arg1, arg2);
fn CInt Window.mvins_nwstr(Window* self, int y, int x, CInt* arg1, CInt arg2) @inline { if (wmove(self, y, x) == ERR) return ERR; return wins_nwstr(self, arg1, arg2); }
fn CInt Window.getpary(Window* self) @inline => getpary(self);
fn bool Window.is_leaveok(Window* self) @inline => is_leaveok(self);
fn CInt Window.insch(Window* self, Chtype arg1) @inline => winsch(self, arg1);
fn CInt Window.mvinsch(Window* self, int y, int x, Chtype arg1) @inline { if (wmove(self, y, x) == ERR) return ERR; return winsch(self, arg1); }
fn CInt Window.notimeout(Window* self, bool arg1) @inline => notimeout(self, arg1);
fn CInt Window.in_wchstr(Window* self, void* arg1) @inline => win_wchstr(self, arg1);
fn CInt Window.mvin_wchstr(Window* self, int y, int x, void* arg1) @inline { if (wmove(self, y, x) == ERR) return ERR; return win_wchstr(self, arg1); }
fn CInt Window.mvwhline_set(Window* self, CInt arg1, CInt arg2, void* arg3, CInt arg4) @inline => mvwhline_set(self, arg1, arg2, arg3, arg4);
fn void Window.wcursyncup(Window* self) @inline => wcursyncup(self);
fn CInt Window.wgetdelay(Window* self) @inline => wgetdelay(self);
fn CInt Window.mvwgetdelay(Window* self, int y, int x) @inline { if (wmove(self, y, x) == ERR) return ERR; return wgetdelay(self); }
fn CInt Window.border_set(Window* self, void* arg1, void* arg2, void* arg3, void* arg4, void* arg5, void* arg6, void* arg7, void* arg8) @inline => wborder_set(self, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8);
fn CInt Window.mvborder_set(Window* self, int y, int x, void* arg1, void* arg2, void* arg3, void* arg4, void* arg5, void* arg6, void* arg7, void* arg8) @inline { if (wmove(self, y, x) == ERR) return ERR; return wborder_set(self, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8); }
fn CInt Window.mvwvline_set(Window* self, CInt arg1, CInt arg2, void* arg3, CInt arg4) @inline => mvwvline_set(self, arg1, arg2, arg3, arg4);
fn CInt Window.getstr(Window* self, ZString arg1) @inline => wgetstr(self, arg1);
fn CInt Window.mvgetstr(Window* self, int y, int x, ZString arg1) @inline { if (wmove(self, y, x) == ERR) return ERR; return wgetstr(self, arg1); }
fn CInt Window.ins_wstr(Window* self, CInt* arg1) @inline => wins_wstr(self, arg1);
fn CInt Window.mvins_wstr(Window* self, int y, int x, CInt* arg1) @inline { if (wmove(self, y, x) == ERR) return ERR; return wins_wstr(self, arg1); }
fn CInt Window.wgetscrreg(Window* self, CInt* arg1, CInt* arg2) @inline => wgetscrreg(self, arg1, arg2);
fn CInt Window.mvwgetscrreg(Window* self, int y, int x, CInt* arg1, CInt* arg2) @inline { if (wmove(self, y, x) == ERR) return ERR; return wgetscrreg(self, arg1, arg2); }
fn CInt Window.addnwstr(Window* self, CInt* arg1, CInt arg2) @inline => waddnwstr(self, arg1, arg2);
fn CInt Window.mvaddnwstr(Window* self, int y, int x, CInt* arg1, CInt arg2) @inline { if (wmove(self, y, x) == ERR) return ERR; return waddnwstr(self, arg1, arg2); }
fn CInt Window.scrl(Window* self, CInt arg1) @inline => wscrl(self, arg1);
fn CInt Window.mvscrl(Window* self, int y, int x, CInt arg1) @inline { if (wmove(self, y, x) == ERR) return ERR; return wscrl(self, arg1); }
fn CInt Window.touchwin(Window* self) @inline => touchwin(self);
fn CInt Window.clrtobot(Window* self) @inline => wclrtobot(self);
fn CInt Window.mvclrtobot(Window* self, int y, int x) @inline { if (wmove(self, y, x) == ERR) return ERR; return wclrtobot(self); }
fn CInt Window.addchstr(Window* self, Chtype* arg1) @inline => waddchstr(self, arg1);
fn CInt Window.mvaddchstr(Window* self, int y, int x, Chtype* arg1) @inline { if (wmove(self, y, x) == ERR) return ERR; return waddchstr(self, arg1); }
fn CInt Window.addnstr(Window* self, ZString arg1, CInt arg2) @inline => waddnstr(self, arg1, arg2);
fn CInt Window.mvaddnstr(Window* self, int y, int x, ZString arg1, CInt arg2) @inline { if (wmove(self, y, x) == ERR) return ERR; return waddnstr(self, arg1, arg2); }
fn CInt Window.mvwinnwstr(Window* self, CInt arg1, CInt arg2, CInt* arg3, CInt arg4) @inline => mvwinnwstr(self, arg1, arg2, arg3, arg4);
fn CInt Window.getcurx(Window* self) @inline => getcurx(self);
fn CInt Window.mvwinchnstr(Window* self, CInt arg1, CInt arg2, Chtype* arg3, CInt arg4) @inline => mvwinchnstr(self, arg1, arg2, arg3, arg4);
fn CInt Window.addchnstr(Window* self, Chtype* arg1, CInt arg2) @inline => waddchnstr(self, arg1, arg2);
fn CInt Window.mvaddchnstr(Window* self, int y, int x, Chtype* arg1, CInt arg2) @inline { if (wmove(self, y, x) == ERR) return ERR; return waddchnstr(self, arg1, arg2); }
fn CInt Window.mvwadd_wch(Window* self, CInt arg1, CInt arg2, void* arg3) @inline => mvwadd_wch(self, arg1, arg2, arg3);
fn CInt Window.box(Window* self, Chtype arg1, Chtype arg2) @inline => box(self, arg1, arg2);
fn CInt Window.mvwinsstr(Window* self, CInt arg1, CInt arg2, ZString arg3) @inline => mvwinsstr(self, arg1, arg2, arg3);
fn CInt Window.ins_wch(Window* self, void* arg1) @inline => wins_wch(self, arg1);
fn CInt Window.mvins_wch(Window* self, int y, int x, void* arg1) @inline { if (wmove(self, y, x) == ERR) return ERR; return wins_wch(self, arg1); }
fn CInt Window.in_wch(Window* self, void* arg1) @inline => win_wch(self, arg1);
fn CInt Window.mvin_wch(Window* self, int y, int x, void* arg1) @inline { if (wmove(self, y, x) == ERR) return ERR; return win_wch(self, arg1); }
fn CInt Window.refresh(Window* self) @inline => wrefresh(self);
fn CInt Window.mvrefresh(Window* self, int y, int x) @inline { if (wmove(self, y, x) == ERR) return ERR; return wrefresh(self); }
fn CInt Window.mvwgetnstr(Window* self, CInt arg1, CInt arg2, ZString arg3, CInt arg4) @inline => mvwgetnstr(self, arg1, arg2, arg3, arg4);
fn CInt Window.overlay(Window* self, Window* arg1) @inline => overlay(self, arg1);
fn bool Window.is_wintouched(Window* self) @inline => is_wintouched(self);
fn CInt Window.color_set(Window* self, CShort arg1, void* arg2) @inline => wcolor_set(self, arg1, arg2);
fn CInt Window.mvcolor_set(Window* self, int y, int x, CShort arg1, void* arg2) @inline { if (wmove(self, y, x) == ERR) return ERR; return wcolor_set(self, arg1, arg2); }
fn CInt Window.move(Window* self, CInt arg1, CInt arg2) @inline => wmove(self, arg1, arg2);
fn CInt Window.mvmove(Window* self, int y, int x, CInt arg1, CInt arg2) @inline { if (wmove(self, y, x) == ERR) return ERR; return wmove(self, arg1, arg2); }
fn CInt Window.mvwinwstr(Window* self, CInt arg1, CInt arg2, CInt* arg3) @inline => mvwinwstr(self, arg1, arg2, arg3);
fn CInt Window.mvwadd_wchstr(Window* self, CInt arg1, CInt arg2, void* arg3) @inline => mvwadd_wchstr(self, arg1, arg2, arg3);
fn CInt Window.pechochar(Window* self, Chtype arg1) @inline => pechochar(self, arg1);
fn CInt Window.deleteln(Window* self) @inline => wdeleteln(self);
fn CInt Window.mvdeleteln(Window* self, int y, int x) @inline { if (wmove(self, y, x) == ERR) return ERR; return wdeleteln(self); }
fn CInt Window.meta(Window* self, bool arg1) @inline => meta(self, arg1);
fn CInt Window.in_wchnstr(Window* self, void* arg1, CInt arg2) @inline => win_wchnstr(self, arg1, arg2);
fn CInt Window.mvin_wchnstr(Window* self, int y, int x, void* arg1, CInt arg2) @inline { if (wmove(self, y, x) == ERR) return ERR; return win_wchnstr(self, arg1, arg2); }
fn CInt Window.nodelay(Window* self, bool arg1) @inline => nodelay(self, arg1);
fn Chtype Window.inch(Window* self) @inline => winch(self);
fn Chtype Window.mvinch(Window* self, int y, int x) @inline { if (wmove(self, y, x) == ERR) return (Chtype)ERR; return winch(self); }
fn bool Window.is_idcok(Window* self) @inline => is_idcok(self);
fn bool Window.is_idlok(Window* self) @inline => is_idlok(self);
fn CInt Window.innwstr(Window* self, CInt* arg1, CInt arg2) @inline => winnwstr(self, arg1, arg2);
fn CInt Window.mvinnwstr(Window* self, int y, int x, CInt* arg1, CInt arg2) @inline { if (wmove(self, y, x) == ERR) return ERR; return winnwstr(self, arg1, arg2); }
fn CInt Window.mvwinnstr(Window* self, CInt arg1, CInt arg2, ZString arg3, CInt arg4) @inline => mvwinnstr(self, arg1, arg2, arg3, arg4);
fn CInt Window.mvwhline(Window* self, CInt arg1, CInt arg2, Chtype arg3, CInt arg4) @inline => mvwhline(self, arg1, arg2, arg3, arg4);
fn CInt Window.attroff(Window* self, CInt arg1) @inline => wattroff(self, arg1);
fn CInt Window.mvattroff(Window* self, int y, int x, CInt arg1) @inline { if (wmove(self, y, x) == ERR) return ERR; return wattroff(self, arg1); }
fn CInt Window.getmaxy(Window* self) @inline => getmaxy(self);
fn CInt Window.mvwaddnstr(Window* self, CInt arg1, CInt arg2, ZString arg3, CInt arg4) @inline => mvwaddnstr(self, arg1, arg2, arg3, arg4);
fn CInt Window.getch(Window* self) @inline => wgetch(self);
fn CInt Window.mvgetch(Window* self, int y, int x) @inline { if (wmove(self, y, x) == ERR) return ERR; return wgetch(self); }
fn CInt Window.attr_get(Window* self, AttrT* arg1, CShort* arg2, void* arg3) @inline => wattr_get(self, arg1, arg2, arg3);
fn CInt Window.mvattr_get(Window* self, int y, int x, AttrT* arg1, CShort* arg2, void* arg3) @inline { if (wmove(self, y, x) == ERR) return ERR; return wattr_get(self, arg1, arg2, arg3); }
fn CInt Window.mvwaddchstr(Window* self, CInt arg1, CInt arg2, Chtype* arg3) @inline => mvwaddchstr(self, arg1, arg2, arg3);
fn CInt Window.mvwdelch(Window* self, CInt arg1, CInt arg2) @inline => mvwdelch(self, arg1, arg2);
fn void Window.wsyncup(Window* self) @inline => wsyncup(self);
fn CInt Window.add_wchstr(Window* self, void* arg1) @inline => wadd_wchstr(self, arg1);
fn CInt Window.mvadd_wchstr(Window* self, int y, int x, void* arg1) @inline { if (wmove(self, y, x) == ERR) return ERR; return wadd_wchstr(self, arg1); }
fn CInt Window.mvwins_nwstr(Window* self, CInt arg1, CInt arg2, CInt* arg3, CInt arg4) @inline => mvwins_nwstr(self, arg1, arg2, arg3, arg4);
fn CInt Window.addwstr(Window* self, CInt* arg1) @inline => waddwstr(self, arg1);
fn CInt Window.mvaddwstr(Window* self, int y, int x, CInt* arg1) @inline { if (wmove(self, y, x) == ERR) return ERR; return waddwstr(self, arg1); }
fn Chtype Window.mvwinch(Window* self, CInt arg1, CInt arg2) @inline => mvwinch(self, arg1, arg2);
fn CInt Window.hline(Window* self, Chtype arg1, CInt arg2) @inline => whline(self, arg1, arg2);
fn CInt Window.mvhline(Window* self, int y, int x, Chtype arg1, CInt arg2) @inline { if (wmove(self, y, x) == ERR) return ERR; return whline(self, arg1, arg2); }
fn bool Window.is_cleared(Window* self) @inline => is_cleared(self);
fn CInt Window.inchnstr(Window* self, Chtype* arg1, CInt arg2) @inline => winchnstr(self, arg1, arg2);
fn CInt Window.mvinchnstr(Window* self, int y, int x, Chtype* arg1, CInt arg2) @inline { if (wmove(self, y, x) == ERR) return ERR; return winchnstr(self, arg1, arg2); }
fn CInt Window.innstr(Window* self, ZString arg1, CInt arg2) @inline => winnstr(self, arg1, arg2);
fn CInt Window.mvinnstr(Window* self, int y, int x, ZString arg1, CInt arg2) @inline { if (wmove(self, y, x) == ERR) return ERR; return winnstr(self, arg1, arg2); }
fn CInt Window.mvwins_wch(Window* self, CInt arg1, CInt arg2, void* arg3) @inline => mvwins_wch(self, arg1, arg2, arg3);
fn CInt Window.mvwins_wstr(Window* self, CInt arg1, CInt arg2, CInt* arg3) @inline => mvwins_wstr(self, arg1, arg2, arg3);
fn CInt Window.bkgrnd(Window* self, void* arg1) @inline => wbkgrnd(self, arg1);
fn CInt Window.mvbkgrnd(Window* self, int y, int x, void* arg1) @inline { if (wmove(self, y, x) == ERR) return ERR; return wbkgrnd(self, arg1); }
fn bool Window.is_scrollok(Window* self) @inline => is_scrollok(self);
fn CInt Window.getmaxx(Window* self) @inline => getmaxx(self);
fn bool Window.is_immedok(Window* self) @inline => is_immedok(self);
fn CInt Window.getbkgrnd(Window* self, void* arg1) @inline => wgetbkgrnd(self, arg1);
fn CInt Window.mvgetbkgrnd(Window* self, int y, int x, void* arg1) @inline { if (wmove(self, y, x) == ERR) return ERR; return wgetbkgrnd(self, arg1); }
fn CInt Window.mvwinsnstr(Window* self, CInt arg1, CInt arg2, ZString arg3, CInt arg4) @inline => mvwinsnstr(self, arg1, arg2, arg3, arg4);
fn CInt Window.putwin(Window* self, void* arg1) @inline => putwin(self, arg1);
fn CInt Window.mvwin_wchstr(Window* self, CInt arg1, CInt arg2, void* arg3) @inline => mvwin_wchstr(self, arg1, arg2, arg3);
fn CInt Window.chgat(Window* self, CInt arg1, AttrT arg2, CShort arg3, void* arg4) @inline => wchgat(self, arg1, arg2, arg3, arg4);
fn CInt Window.mvchgat(Window* self, int y, int x, CInt arg1, AttrT arg2, CShort arg3, void* arg4) @inline { if (wmove(self, y, x) == ERR) return ERR; return wchgat(self, arg1, arg2, arg3, arg4); }
fn CInt Window.getcury(Window* self) @inline => getcury(self);
fn CInt Window.insdelln(Window* self, CInt arg1) @inline => winsdelln(self, arg1);
fn CInt Window.mvinsdelln(Window* self, int y, int x, CInt arg1) @inline { if (wmove(self, y, x) == ERR) return ERR; return winsdelln(self, arg1); }
fn CInt Window.mvwadd_wchnstr(Window* self, CInt arg1, CInt arg2, void* arg3, CInt arg4) @inline => mvwadd_wchnstr(self, arg1, arg2, arg3, arg4);
fn CInt Window.attrset(Window* self, CInt arg1) @inline => wattrset(self, arg1);
fn CInt Window.mvattrset(Window* self, int y, int x, CInt arg1) @inline { if (wmove(self, y, x) == ERR) return ERR; return wattrset(self, arg1); }
fn CInt Window.standout(Window* self) @inline => wstandout(self);
fn CInt Window.mvstandout(Window* self, int y, int x) @inline { if (wmove(self, y, x) == ERR) return ERR; return wstandout(self); }
fn CInt Window.keypad(Window* self, bool arg1) @inline => keypad(self, arg1);
fn CInt Window.attr_off(Window* self, AttrT arg1, void* arg2) @inline => wattr_off(self, arg1, arg2);
fn CInt Window.mvattr_off(Window* self, int y, int x, AttrT arg1, void* arg2) @inline { if (wmove(self, y, x) == ERR) return ERR; return wattr_off(self, arg1, arg2); }
fn void Window.bkgrndset(Window* self, void* arg1) @inline => wbkgrndset(self, arg1);
fn CInt Window.vline(Window* self, Chtype arg1, CInt arg2) @inline => wvline(self, arg1, arg2);
fn CInt Window.mvvline(Window* self, int y, int x, Chtype arg1, CInt arg2) @inline { if (wmove(self, y, x) == ERR) return ERR; return wvline(self, arg1, arg2); }
fn CInt Window.mvwaddnwstr(Window* self, CInt arg1, CInt arg2, CInt* arg3, CInt arg4) @inline => mvwaddnwstr(self, arg1, arg2, arg3, arg4);
fn CInt Window.clearok(Window* self, bool arg1) @inline => clearok(self, arg1);
fn CInt Window.get_wstr(Window* self, CUInt* arg1) @inline => wget_wstr(self, arg1);
fn CInt Window.mvget_wstr(Window* self, int y, int x, CUInt* arg1) @inline { if (wmove(self, y, x) == ERR) return ERR; return wget_wstr(self, arg1); }
fn CInt Window.mvwin_wchnstr(Window* self, CInt arg1, CInt arg2, void* arg3, CInt arg4) @inline => mvwin_wchnstr(self, arg1, arg2, arg3, arg4);
fn CInt Window.mvwget_wch(Window* self, CInt arg1, CInt arg2, CUInt* arg3) @inline => mvwget_wch(self, arg1, arg2, arg3);
fn CInt Window.idlok(Window* self, bool arg1) @inline => idlok(self, arg1);
fn CInt Window.border(Window* self, Chtype arg1, Chtype arg2, Chtype arg3, Chtype arg4, Chtype arg5, Chtype arg6, Chtype arg7, Chtype arg8) @inline => wborder(self, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8);
fn CInt Window.mvborder(Window* self, int y, int x, Chtype arg1, Chtype arg2, Chtype arg3, Chtype arg4, Chtype arg5, Chtype arg6, Chtype arg7, Chtype arg8) @inline { if (wmove(self, y, x) == ERR) return ERR; return wborder(self, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8); }

// 6. Idiomatic C3 methods on Screen*
fn CInt Screen.slk_attroff(Screen* self, Chtype arg1) @inline => slk_attroff_sp(self, arg1);
fn bool Screen.can_change_color(Screen* self) @inline => can_change_color_sp(self);
fn Window* Screen.getwin(Screen* self, void* arg1) @inline => getwin_sp(self, arg1);
fn CInt Screen.use_screen(Screen* self, NcursesScreenCb arg1, void* arg2) @inline => use_screen(self, arg1, arg2);
fn AttrT Screen.term_attrs(Screen* self) @inline => term_attrs_sp(self);
fn CInt Screen.echo(Screen* self) @inline => echo_sp(self);
fn CInt Screen.assume_default_colors(Screen* self, CInt arg1, CInt arg2) @inline => assume_default_colors_sp(self, arg1, arg2);
fn bool Screen.isendwin(Screen* self) @inline => isendwin_sp(self);
fn void Screen.filter(Screen* self) @inline => filter_sp(self);
fn CInt Screen.slk_color(Screen* self, CShort arg1) @inline => slk_color_sp(self, arg1);
fn void Screen.update_panels(Screen* self) @inline => update_panels_sp(self);
fn CInt Screen.mvcur(Screen* self, CInt arg1, CInt arg2, CInt arg3, CInt arg4) @inline => mvcur_sp(self, arg1, arg2, arg3, arg4);
fn CInt Screen.killwchar(Screen* self, CInt* arg1) @inline => killwchar_sp(self, arg1);
fn CInt Screen.noecho(Screen* self) @inline => noecho_sp(self);
fn CInt Screen.pair_content(Screen* self, CShort arg1, CShort* arg2, CShort* arg3) @inline => pair_content_sp(self, arg1, arg2, arg3);
fn CInt Screen.keyok(Screen* self, CInt arg1, bool arg2) @inline => keyok_sp(self, arg1, arg2);
fn ZString Screen.keyname(Screen* self, CInt arg1) @inline => keyname_sp(self, arg1);
fn CInt Screen.unget_wch(Screen* self, CInt arg1) @inline => unget_wch_sp(self, arg1);
fn CInt Screen.nocbreak(Screen* self) @inline => nocbreak_sp(self);
fn CInt Screen.use_default_colors(Screen* self) @inline => use_default_colors_sp(self);
fn CInt Screen.curs_set(Screen* self, CInt arg1) @inline => curs_set_sp(self, arg1);
fn CInt Screen.ungetch(Screen* self, CInt arg1) @inline => ungetch_sp(self, arg1);
fn CInt Screen.erasewchar(Screen* self, CInt* arg1) @inline => erasewchar_sp(self, arg1);
fn CInt Screen.slk_attrset(Screen* self, Chtype arg1) @inline => slk_attrset_sp(self, arg1);
fn CInt Screen.raw(Screen* self) @inline => raw_sp(self);
fn CInt Screen.baudrate(Screen* self) @inline => baudrate_sp(self);
fn CInt Screen.doupdate(Screen* self) @inline => doupdate_sp(self);
fn CInt Screen.delay_output(Screen* self, CInt arg1) @inline => delay_output_sp(self, arg1);
fn CInt Screen.beep(Screen* self) @inline => beep_sp(self);
fn Chtype Screen.termattrs(Screen* self) @inline => termattrs_sp(self);
fn CInt Screen.free_pair(Screen* self, CInt arg1) @inline => free_pair_sp(self, arg1);
fn CInt Screen.vid_puts(Screen* self, AttrT arg1, CShort arg2, void* arg3, void* arg4) @inline => vid_puts_sp(self, arg1, arg2, arg3, arg4);
fn void Screen.qiflush(Screen* self) @inline => qiflush_sp(self);
fn CInt Screen.slk_set(Screen* self, CInt arg1, ZString arg2, CInt arg3) @inline => slk_set_sp(self, arg1, arg2, arg3);
fn CInt Screen.ungetmouse(Screen* self, Mevent* arg1) @inline => ungetmouse_sp(self, arg1);
fn bool Screen.is_term_resized(Screen* self, CInt arg1, CInt arg2) @inline => is_term_resized_sp(self, arg1, arg2);
fn void Screen.use_tioctl(Screen* self, bool arg1) @inline => use_tioctl_sp(self, arg1);
fn CInt Screen.define_key(Screen* self, ZString arg1, CInt arg2) @inline => define_key_sp(self, arg1, arg2);
fn CInt Screen.resetty(Screen* self) @inline => resetty_sp(self);
fn CInt Screen.start_color(Screen* self) @inline => start_color_sp(self);
fn Screen* Screen.set_term(Screen* self) @inline => set_term(self);
fn CInt Screen.endwin(Screen* self) @inline => endwin_sp(self);
fn CInt Screen.reset_shell_mode(Screen* self) @inline => reset_shell_mode_sp(self);
fn CInt Screen.slk_attr_set(Screen* self, AttrT arg1, CShort arg2, void* arg3) @inline => slk_attr_set_sp(self, arg1, arg2, arg3);
fn CInt Screen.extended_color_content(Screen* self, CInt arg1, CInt* arg2, CInt* arg3, CInt* arg4) @inline => extended_color_content_sp(self, arg1, arg2, arg3, arg4);
fn ZString Screen.keybound(Screen* self, CInt arg1, CInt arg2) @inline => keybound_sp(self, arg1, arg2);
fn CInt Screen.nonl(Screen* self) @inline => nonl_sp(self);
fn bool Screen.has_mouse(Screen* self) @inline => has_mouse_sp(self);
fn CInt Screen.cbreak(Screen* self) @inline => cbreak_sp(self);
fn CInt Screen.slk_attron(Screen* self, Chtype arg1) @inline => slk_attron_sp(self, arg1);
fn CInt Screen.slk_clear(Screen* self) @inline => slk_clear_sp(self);
fn CInt Screen.typeahead(Screen* self, CInt arg1) @inline => typeahead_sp(self, arg1);
fn CInt Screen.set_tabsize(Screen* self, CInt arg1) @inline => set_tabsize_sp(self, arg1);
fn CInt* Screen.wunctrl(Screen* self, void* arg1) @inline => wunctrl_sp(self, arg1);
fn Screen* Screen.newterm(Screen* self, ZString arg1, void* arg2, void* arg3) @inline => newterm_sp(self, arg1, arg2, arg3);
fn CInt Screen.flushinp(Screen* self) @inline => flushinp_sp(self);
fn CInt Screen.getmouse(Screen* self, Mevent* arg1) @inline => getmouse_sp(self, arg1);
fn void Screen.delscreen(Screen* self) @inline => delscreen(self);
fn CInt Screen.resizeterm(Screen* self, CInt arg1, CInt arg2) @inline => resizeterm_sp(self, arg1, arg2);
fn CInt Screen.set_escdelay(Screen* self, CInt arg1) @inline => set_escdelay_sp(self, arg1);
fn CInt Screen.slk_restore(Screen* self) @inline => slk_restore_sp(self);
fn ZString Screen.termname(Screen* self) @inline => termname_sp(self);
fn CInt Screen.savetty(Screen* self) @inline => savetty_sp(self);
fn CInt Screen.flash(Screen* self) @inline => flash_sp(self);
fn CInt Screen.slk_touch(Screen* self) @inline => slk_touch_sp(self);
fn void Screen.reset_color_pairs(Screen* self) @inline => reset_color_pairs_sp(self);
fn void Screen.use_env(Screen* self, bool arg1) @inline => use_env_sp(self, arg1);
fn void Screen.noqiflush(Screen* self) @inline => noqiflush_sp(self);
fn CInt Screen.color_content(Screen* self, CShort arg1, CShort* arg2, CShort* arg3, CShort* arg4) @inline => color_content_sp(self, arg1, arg2, arg3, arg4);
fn bool Screen.has_il(Screen* self) @inline => has_il_sp(self);
fn CInt Screen.scr_init(Screen* self, ZString arg1) @inline => scr_init_sp(self, arg1);
fn CInt Screen.vid_attr(Screen* self, AttrT arg1, CShort arg2, void* arg3) @inline => vid_attr_sp(self, arg1, arg2, arg3);
fn CInt Screen.slk_refresh(Screen* self) @inline => slk_refresh_sp(self);
fn char Screen.erasechar(Screen* self) @inline => erasechar_sp(self);
fn bool Screen.has_colors(Screen* self) @inline => has_colors_sp(self);
fn CInt Screen.init_extended_pair(Screen* self, CInt arg1, CInt arg2, CInt arg3) @inline => init_extended_pair_sp(self, arg1, arg2, arg3);
fn bool Screen.has_ic(Screen* self) @inline => has_ic_sp(self);
fn Window* Screen.newwin(Screen* self, CInt arg1, CInt arg2, CInt arg3, CInt arg4) @inline => newwin_sp(self, arg1, arg2, arg3, arg4);
fn CInt Screen.scr_set(Screen* self, ZString arg1) @inline => scr_set_sp(self, arg1);
fn CInt Screen.mcprint(Screen* self, ZString arg1, CInt arg2) @inline => mcprint_sp(self, arg1, arg2);
fn CInt Screen.alloc_pair(Screen* self, CInt arg1, CInt arg2) @inline => alloc_pair_sp(self, arg1, arg2);
fn CInt Screen.scr_restore(Screen* self, ZString arg1) @inline => scr_restore_sp(self, arg1);
fn CInt Screen.has_key(Screen* self, CInt arg1) @inline => has_key_sp(self, arg1);
fn CInt Screen.key_defined(Screen* self, ZString arg1) @inline => key_defined_sp(self, arg1);
fn Panel* Screen.ceiling_panel(Screen* self) @inline => ceiling_panel(self);
fn CInt Screen.def_shell_mode(Screen* self) @inline => def_shell_mode_sp(self);
fn CInt Screen.slk_init(Screen* self, CInt arg1) @inline => slk_init_sp(self, arg1);
fn CInt Screen.noraw(Screen* self) @inline => noraw_sp(self);
fn void Screen.nofilter(Screen* self) @inline => nofilter_sp(self);
fn Window* Screen.newpad(Screen* self, CInt arg1, CInt arg2) @inline => newpad_sp(self, arg1, arg2);
fn Form* Screen.new_form(Screen* self, Field** arg1) @inline => new_form_sp(self, arg1);
fn ZString Screen.longname(Screen* self) @inline => longname_sp(self);
fn CInt Screen.extended_slk_color(Screen* self, CInt arg1) @inline => extended_slk_color_sp(self, arg1);
fn CInt Screen.use_legacy_coding(Screen* self, CInt arg1) @inline => use_legacy_coding_sp(self, arg1);
fn CInt Screen.init_color(Screen* self, CShort arg1, CShort arg2, CShort arg3, CShort arg4) @inline => init_color_sp(self, arg1, arg2, arg3, arg4);
fn CInt Screen.vidattr(Screen* self, Chtype arg1) @inline => vidattr_sp(self, arg1);
fn CInt Screen.napms(Screen* self, CInt arg1) @inline => napms_sp(self, arg1);
fn MmaskT Screen.mousemask(Screen* self, MmaskT arg1, MmaskT* arg2) @inline => mousemask_sp(self, arg1, arg2);
fn Menu* Screen.new_menu(Screen* self, Item** arg1) @inline => new_menu_sp(self, arg1);
fn char Screen.killchar(Screen* self) @inline => killchar_sp(self);
fn AttrT Screen.slk_attr(Screen* self) @inline => slk_attr_sp(self);
fn CInt Screen.init_pair(Screen* self, CShort arg1, CShort arg2, CShort arg3) @inline => init_pair_sp(self, arg1, arg2, arg3);
fn CInt Screen.mouseinterval(Screen* self, CInt arg1) @inline => mouseinterval_sp(self, arg1);
fn CInt Screen.slk_noutrefresh(Screen* self) @inline => slk_noutrefresh_sp(self);
fn CInt Screen.vidputs(Screen* self, Chtype arg1, void* arg2) @inline => vidputs_sp(self, arg1, arg2);
fn CInt Screen.extended_pair_content(Screen* self, CInt arg1, CInt* arg2, CInt* arg3) @inline => extended_pair_content_sp(self, arg1, arg2, arg3);
fn CInt Screen.def_prog_mode(Screen* self) @inline => def_prog_mode_sp(self);
fn CInt Screen.halfdelay(Screen* self, CInt arg1) @inline => halfdelay_sp(self, arg1);
fn CInt Screen.nl(Screen* self) @inline => nl_sp(self);
fn Panel* Screen.ground_panel(Screen* self) @inline => ground_panel(self);
fn CInt Screen.resize_term(Screen* self, CInt arg1, CInt arg2) @inline => resize_term_sp(self, arg1, arg2);
fn CInt Screen.ripoffline(Screen* self, CInt arg1, void** arg2, void* arg3) @inline => ripoffline_sp(self, arg1, arg2, arg3);
fn CInt Screen.intrflush(Screen* self, Window* arg1, bool arg2) @inline => intrflush_sp(self, arg1, arg2);
fn CInt Screen.get_escdelay(Screen* self) @inline => get_escdelay_sp(self);
fn CInt Screen.find_pair(Screen* self, CInt arg1, CInt arg2) @inline => find_pair_sp(self, arg1, arg2);
fn CInt Screen.reset_prog_mode(Screen* self) @inline => reset_prog_mode_sp(self);
fn CInt Screen.init_extended_color(Screen* self, CInt arg1, CInt arg2, CInt arg3, CInt arg4) @inline => init_extended_color_sp(self, arg1, arg2, arg3, arg4);
fn ZString Screen.slk_label(Screen* self, CInt arg1) @inline => slk_label_sp(self, arg1);

// 7. Idiomatic methods on Panel*
fn CInt Panel.move_panel(Panel* self, CInt arg1, CInt arg2) @inline => move_panel(self, arg1, arg2);
fn CInt Panel.replace_panel(Panel* self, Window* arg1) @inline => replace_panel(self, arg1);
fn Window* Panel.panel_window(Panel* self) @inline => panel_window(self);
fn Panel* Panel.panel_above(Panel* self) @inline => panel_above(self);
fn CInt Panel.show_panel(Panel* self) @inline => show_panel(self);
fn Panel* Panel.panel_below(Panel* self) @inline => panel_below(self);
fn CInt Panel.del_panel(Panel* self) @inline => del_panel(self);
fn CInt Panel.hide_panel(Panel* self) @inline => hide_panel(self);
fn CInt Panel.bottom_panel(Panel* self) @inline => bottom_panel(self);
fn CInt Panel.panel_hidden(Panel* self) @inline => panel_hidden(self);
fn CInt Panel.set_panel_userptr(Panel* self, void* arg1) @inline => set_panel_userptr(self, arg1);
fn void* Panel.panel_userptr(Panel* self) @inline => panel_userptr(self);
fn CInt Panel.top_panel(Panel* self) @inline => top_panel(self);

// 8. Idiomatic methods on Menu*
fn CInt Menu.top_row(Menu* self) @inline => top_row(self);
fn CInt Menu.menu_opts_on(Menu* self, void* arg1) @inline => menu_opts_on(self, arg1);
fn CInt Menu.set_menu_grey(Menu* self, Chtype arg1) @inline => set_menu_grey(self, arg1);
fn CInt Menu.pos_menu_cursor(Menu* self) @inline => pos_menu_cursor(self);
fn CInt Menu.set_menu_init(Menu* self, void* arg1) @inline => set_menu_init(self, arg1);
fn CInt Menu.set_menu_win(Menu* self, Window* arg1) @inline => set_menu_win(self, arg1);
fn CInt Menu.set_menu_userptr(Menu* self, void* arg1) @inline => set_menu_userptr(self, arg1);
fn CInt Menu.set_item_term(Menu* self, void* arg1) @inline => set_item_term(self, arg1);
fn CInt Menu.menu_pad(Menu* self) @inline => menu_pad(self);
fn CInt Menu.menu_spacing(Menu* self, CInt* arg1, CInt* arg2, CInt* arg3) @inline => menu_spacing(self, arg1, arg2, arg3);
fn CInt Menu.set_menu_spacing(Menu* self, CInt arg1, CInt arg2, CInt arg3) @inline => set_menu_spacing(self, arg1, arg2, arg3);
fn void* Menu.menu_init(Menu* self) @inline => menu_init(self);
fn CInt Menu.set_menu_items(Menu* self, Item** arg1) @inline => set_menu_items(self, arg1);
fn CInt Menu.set_menu_back(Menu* self, Chtype arg1) @inline => set_menu_back(self, arg1);
fn void* Menu.menu_userptr(Menu* self) @inline => menu_userptr(self);
fn ZString Menu.menu_pattern(Menu* self) @inline => menu_pattern(self);
fn Item** Menu.menu_items(Menu* self) @inline => menu_items(self);
fn void* Menu.menu_term(Menu* self) @inline => menu_term(self);
fn CInt Menu.set_menu_opts(Menu* self, void* arg1) @inline => set_menu_opts(self, arg1);
fn Chtype Menu.menu_grey(Menu* self) @inline => menu_grey(self);
fn Window* Menu.menu_sub(Menu* self) @inline => menu_sub(self);
fn CInt Menu.set_menu_sub(Menu* self, Window* arg1) @inline => set_menu_sub(self, arg1);
fn Chtype Menu.menu_back(Menu* self) @inline => menu_back(self);
fn CInt Menu.set_menu_format(Menu* self, CInt arg1, CInt arg2) @inline => set_menu_format(self, arg1, arg2);
fn void* Menu.menu_opts(Menu* self) @inline => menu_opts(self);
fn CInt Menu.unpost_menu(Menu* self) @inline => unpost_menu(self);
fn Window* Menu.menu_win(Menu* self) @inline => menu_win(self);
fn void Menu.menu_format(Menu* self, CInt* arg1, CInt* arg2) @inline => menu_format(self, arg1, arg2);
fn CInt Menu.set_menu_pad(Menu* self, CInt arg1) @inline => set_menu_pad(self, arg1);
fn CInt Menu.set_menu_pattern(Menu* self, ZString arg1) @inline => set_menu_pattern(self, arg1);
fn Item* Menu.current_item(Menu* self) @inline => current_item(self);
fn CInt Menu.post_menu(Menu* self) @inline => post_menu(self);
fn CInt Menu.scale_menu(Menu* self, CInt* arg1, CInt* arg2) @inline => scale_menu(self, arg1, arg2);
fn CInt Menu.item_count(Menu* self) @inline => item_count(self);
fn CInt Menu.set_item_init(Menu* self, void* arg1) @inline => set_item_init(self, arg1);
fn CInt Menu.free_menu(Menu* self) @inline => free_menu(self);
fn CInt Menu.set_menu_mark(Menu* self, ZString arg1) @inline => set_menu_mark(self, arg1);
fn CInt Menu.set_menu_term(Menu* self, void* arg1) @inline => set_menu_term(self, arg1);
fn CInt Menu.menu_driver(Menu* self, CInt arg1) @inline => menu_driver(self, arg1);
fn CInt Menu.set_menu_fore(Menu* self, Chtype arg1) @inline => set_menu_fore(self, arg1);
fn Chtype Menu.menu_fore(Menu* self) @inline => menu_fore(self);
fn CInt Menu.set_top_row(Menu* self, CInt arg1) @inline => set_top_row(self, arg1);
fn void* Menu.item_init(Menu* self) @inline => item_init(self);
fn CInt Menu.menu_opts_off(Menu* self, void* arg1) @inline => menu_opts_off(self, arg1);
fn ZString Menu.menu_mark(Menu* self) @inline => menu_mark(self);
fn CInt Menu.set_current_item(Menu* self, Item* item) @inline => set_current_item(self, item);
fn void* Menu.item_term(Menu* self) @inline => item_term(self);

// 9. Idiomatic methods on Item*
fn CInt Item.item_opts_off(Item* self, void* arg1) @inline => item_opts_off(self, arg1);
fn CInt Item.set_item_userptr(Item* self, void* arg1) @inline => set_item_userptr(self, arg1);
fn CInt Item.item_opts_on(Item* self, void* arg1) @inline => item_opts_on(self, arg1);
fn CInt Item.item_index(Item* self) @inline => item_index(self);
fn ZString Item.item_name(Item* self) @inline => item_name(self);
fn void* Item.item_userptr(Item* self) @inline => item_userptr(self);
fn CInt Item.set_item_opts(Item* self, void* arg1) @inline => set_item_opts(self, arg1);
fn bool Item.item_visible(Item* self) @inline => item_visible(self);
fn void* Item.item_opts(Item* self) @inline => item_opts(self);
fn bool Item.item_value(Item* self) @inline => item_value(self);
fn CInt Item.set_item_value(Item* self, bool arg1) @inline => set_item_value(self, arg1);
fn ZString Item.item_description(Item* self) @inline => item_description(self);
fn CInt Item.free_item(Item* self) @inline => free_item(self);

// 10. Idiomatic methods on Form*
fn bool Form.data_behind(Form* self) @inline => data_behind(self);
fn CInt Form.set_form_term(Form* self, void* arg1) @inline => set_form_term(self, arg1);
fn CInt Form.form_driver_w(Form* self, CInt arg1, CInt arg2) @inline => form_driver_w(self, arg1, arg2);
fn void* Form.field_term(Form* self) @inline => field_term(self);
fn CInt Form.set_field_init(Form* self, void* arg1) @inline => set_field_init(self, arg1);
fn CInt Form.set_form_opts(Form* self, void* arg1) @inline => set_form_opts(self, arg1);
fn Window* Form.form_win(Form* self) @inline => form_win(self);
fn CInt Form.set_field_term(Form* self, void* arg1) @inline => set_field_term(self, arg1);
fn void* Form.form_opts(Form* self) @inline => form_opts(self);
fn CInt Form.set_current_field(Form* self, Field* arg1) @inline => set_current_field(self, arg1);
fn CInt Form.set_form_sub(Form* self, Window* arg1) @inline => set_form_sub(self, arg1);
fn CInt Form.set_form_fields(Form* self, Field** arg1) @inline => set_form_fields(self, arg1);
fn CInt Form.form_opts_off(Form* self, void* arg1) @inline => form_opts_off(self, arg1);
fn bool Form.data_ahead(Form* self) @inline => data_ahead(self);
fn CInt Form.set_form_userptr(Form* self, void* arg1) @inline => set_form_userptr(self, arg1);
fn CInt Form.free_form(Form* self) @inline => free_form(self);
fn Field* Form.current_field(Form* self) @inline => current_field(self);
fn Field** Form.form_fields(Form* self) @inline => form_fields(self);
fn void* Form.form_userptr(Form* self) @inline => form_userptr(self);
fn CInt Form.post_form(Form* self) @inline => post_form(self);
fn void* Form.form_init(Form* self) @inline => form_init(self);
fn void* Form.field_init(Form* self) @inline => field_init(self);
fn CInt Form.set_form_init(Form* self, void* arg1) @inline => set_form_init(self, arg1);
fn CInt Form.form_opts_on(Form* self, void* arg1) @inline => form_opts_on(self, arg1);
fn CInt Form.pos_form_cursor(Form* self) @inline => pos_form_cursor(self);
fn void* Form.form_term(Form* self) @inline => form_term(self);
fn CInt Form.unfocus_current_field(Form* self) @inline => unfocus_current_field(self);
fn CInt Form.unpost_form(Form* self) @inline => unpost_form(self);
fn CInt Form.form_driver(Form* self, CInt arg1) @inline => form_driver(self, arg1);
fn CInt Form.set_form_win(Form* self, Window* arg1) @inline => set_form_win(self, arg1);
fn CInt Form.set_form_page(Form* self, CInt arg1) @inline => set_form_page(self, arg1);
fn CInt Form.field_count(Form* self) @inline => field_count(self);
fn CInt Form.scale_form(Form* self, CInt* arg1, CInt* arg2) @inline => scale_form(self, arg1, arg2);
fn CInt Form.form_page(Form* self) @inline => form_page(self);
fn Window* Form.form_sub(Form* self) @inline => form_sub(self);

// 11. Idiomatic methods on Field*
fn void* Field.field_arg(Field* self) @inline => field_arg(self);
fn CInt Field.dynamic_field_info(Field* self, CInt* arg1, CInt* arg2, CInt* arg3) @inline => dynamic_field_info(self, arg1, arg2, arg3);
fn CInt Field.set_max_field(Field* self, CInt arg1) @inline => set_max_field(self, arg1);
fn void* Field.field_opts(Field* self) @inline => field_opts(self);
fn CInt Field.set_field_status(Field* self, bool arg1) @inline => set_field_status(self, arg1);
fn CInt Field.field_pad(Field* self) @inline => field_pad(self);
fn CInt Field.set_new_page(Field* self, bool arg1) @inline => set_new_page(self, arg1);
fn CInt Field.set_field_buffer(Field* self, CInt arg1, ZString arg2) @inline => set_field_buffer(self, arg1, arg2);
fn ZString Field.field_buffer(Field* self, CInt arg1) @inline => field_buffer(self, arg1);
fn Field* Field.dup_field(Field* self, CInt arg1, CInt arg2) @inline => dup_field(self, arg1, arg2);
fn CInt Field.field_info(Field* self, CInt* arg1, CInt* arg2, CInt* arg3, CInt* arg4, CInt* arg5, CInt* arg6) @inline => field_info(self, arg1, arg2, arg3, arg4, arg5, arg6);
fn bool Field.field_status(Field* self) @inline => field_status(self);
fn CInt Field.set_field_back(Field* self, Chtype arg1) @inline => set_field_back(self, arg1);
fn CInt Field.field_just(Field* self) @inline => field_just(self);
fn CInt Field.move_field(Field* self, CInt arg1, CInt arg2) @inline => move_field(self, arg1, arg2);
fn CInt Field.set_field_userptr(Field* self, void* arg1) @inline => set_field_userptr(self, arg1);
fn CInt Field.field_index(Field* self) @inline => field_index(self);
fn bool Field.new_page(Field* self) @inline => new_page(self);
fn CInt Field.set_field_opts(Field* self, void* arg1) @inline => set_field_opts(self, arg1);
fn void* Field.field_userptr(Field* self) @inline => field_userptr(self);
fn CInt Field.free_field(Field* self) @inline => free_field(self);
fn FieldType* Field.field_type(Field* self) @inline => field_type(self);
fn CInt Field.set_field_just(Field* self, CInt arg1) @inline => set_field_just(self, arg1);
fn Field* Field.link_field(Field* self, CInt arg1, CInt arg2) @inline => link_field(self, arg1, arg2);
fn CInt Field.field_opts_off(Field* self, void* arg1) @inline => field_opts_off(self, arg1);
fn CInt Field.set_field_pad(Field* self, CInt arg1) @inline => set_field_pad(self, arg1);
fn Chtype Field.field_fore(Field* self) @inline => field_fore(self);
fn Chtype Field.field_back(Field* self) @inline => field_back(self);
fn CInt Field.field_opts_on(Field* self, void* arg1) @inline => field_opts_on(self, arg1);
fn CInt Field.set_field_fore(Field* self, Chtype arg1) @inline => set_field_fore(self, arg1);
