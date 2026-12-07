DARK_GRAY = "\033[38;2;135;135;135m"
RESET = "\033[0m"

formatter = get_ipython().display_formatter.formatters['text/plain']
int_fmt = formatter.for_type(int, None)
str_fmt = formatter.for_type(str, None)

def hexon():
    formatter.for_type(int, lambda x, p, _: p.text(f"{x}\t{DARK_GRAY}{x:#x}{RESET}"))

def hexoff():
    formatter.for_type(int, int_fmt)

def stron():
    formatter.for_type(str, lambda x, p, _: p.text(f"{repr(x)}\t{DARK_GRAY}{len(x)}{RESET}"))

def stroff():
    formatter.for_type(str, str_fmt)

hexon()
stron()
