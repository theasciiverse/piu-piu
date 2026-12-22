/* piu-piu.exe, the Windows start program of the Asciiverse build: the game
 * is a bash script, so this runs it on the MSYS2 bash packed beside it
 * (lib/usr/bin/bash.exe, with the few MSYS2 tools the game calls and the
 * DLLs they need; MSYS2 takes lib/ as its root). Settings go to
 * %LOCALAPPDATA%\piu-piu (XDG_STATE_HOME, unless it is set already).
 * Ours, GPL-3.0-or-later like the game. */
#include <windows.h>
#include <stdio.h>
#include <stdlib.h>
#include <wchar.h>

static void slashes(wchar_t *s) { for (; *s; s++) if (*s == L'\\') *s = L'/'; }

static void default_env(const wchar_t *name, const wchar_t *from, const wchar_t *tail)
{
	wchar_t buf[4096];
	if (GetEnvironmentVariableW(name, NULL, 0)) return;
	if (from) {
		DWORD n = GetEnvironmentVariableW(from, buf, 4000);
		if (!n || n >= 4000) return;
		slashes(buf);
		if (tail) wcscat(buf, tail);
	} else {
		wcscpy(buf, tail);
	}
	SetEnvironmentVariableW(name, buf);
}

/* one argument quoted the way CommandLineToArgvW reads it back */
static void quote(wchar_t *out, const wchar_t *arg)
{
	wcscat(out, L" \"");
	out += wcslen(out);
	for (;;) {
		int bs = 0;
		while (*arg == L'\\') { arg++; bs++; }
		if (!*arg) { while (bs--) { *out++ = L'\\'; *out++ = L'\\'; } break; }
		if (*arg == L'"') { bs = bs * 2 + 1; }
		while (bs--) *out++ = L'\\';
		*out++ = *arg++;
	}
	*out++ = L'"';
	*out = 0;
}

int wmain(int argc, wchar_t **argv)
{
	static wchar_t dir[MAX_PATH * 4], bash[MAX_PATH * 4], script[MAX_PATH * 4];
	static wchar_t path[32768], cmd[32768];
	DWORD n = GetModuleFileNameW(NULL, dir, MAX_PATH * 4);
	if (!n || n >= MAX_PATH * 4) return 1;
	wchar_t *cut = wcsrchr(dir, L'\\');
	if (cut) *cut = 0;
	swprintf(bash, MAX_PATH * 4, L"%ls\\lib\\usr\\bin\\bash.exe", dir);
	swprintf(script, MAX_PATH * 4, L"%ls\\piu-piu", dir);
	slashes(script);
	if (GetFileAttributesW(bash) == INVALID_FILE_ATTRIBUTES) {
		fwprintf(stderr, L"piu-piu: bash not found at %ls\n", bash);
		return 1;
	}

	default_env(L"XDG_STATE_HOME", L"LOCALAPPDATA", NULL);
	default_env(L"HOME", L"USERPROFILE", NULL);
	default_env(L"TERM", NULL, L"xterm-256color");
	default_env(L"LANG", NULL, L"C.UTF-8");
	swprintf(path, 32768, L"%ls\\lib\\usr\\bin;", dir);
	n = GetEnvironmentVariableW(L"PATH", path + wcslen(path), 32000);
	SetEnvironmentVariableW(L"PATH", path);

	wcscpy(cmd, L"");
	quote(cmd, bash);
	quote(cmd, script);
	for (int i = 1; i < argc; i++) quote(cmd, argv[i]);

	/* Ctrl+C is the game's (bash traps it); this program only waits */
	SetConsoleCtrlHandler(NULL, TRUE);
	STARTUPINFOW si = { sizeof si };
	PROCESS_INFORMATION pi;
	if (!CreateProcessW(bash, cmd + 1, NULL, NULL, TRUE, 0, NULL, NULL, &si, &pi)) {
		fwprintf(stderr, L"piu-piu: could not start bash (error %lu)\n", GetLastError());
		return 1;
	}
	WaitForSingleObject(pi.hProcess, INFINITE);
	DWORD code = 1;
	GetExitCodeProcess(pi.hProcess, &code);
	return (int)code;
}
