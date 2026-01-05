#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQuickStyle>
#include <QQuickWindow>

#ifdef Q_OS_WINDOWS
#include <windows.h>
#include <dwmapi.h>

#pragma comment(lib, "dwmapi.lib")
#ifndef DWMWA_WINDOW_CORNER_PREFERENCE
#define DWMWA_WINDOW_CORNER_PREFERENCE 33
#endif

#ifndef DWMWA_SYSTEMBACKDROP_TYPE
#define DWMWA_SYSTEMBACKDROP_TYPE 38
#endif

#ifndef DWMWA_CAPTION_COLOR
#define DWMWA_CAPTION_COLOR 35
#endif

#ifndef DWMWA_TEXT_COLOR
#define DWMWA_TEXT_COLOR 36
#endif

#ifndef DWMWA_MICA_EFFECT
#define DWMWA_MICA_EFFECT 4
#endif


bool isWindows11() // 判断系统版本号
{
    RTL_OSVERSIONINFOW osvi = { sizeof(osvi) };
    HINSTANCE hMod = GetModuleHandleW(L"ntdll.dll");
    auto rtlGetVersion = (LONG(WINAPI*)(PRTL_OSVERSIONINFOW))GetProcAddress(hMod, "RtlGetVersion");
    if (rtlGetVersion) {
        rtlGetVersion(&osvi);
        return (osvi.dwMajorVersion == 10 && osvi.dwBuildNumber >= 22000);
    }
    return false;
}

void applyWin11Mica(QQuickWindow* window, int radius = 10) // bug
{
    if (!window) return;
    HWND hwnd = reinterpret_cast<HWND>(window->winId());

    window->setFlags(Qt::Window | Qt::CustomizeWindowHint | Qt::WindowMinMaxButtonsHint);

    if (isWindows11())
    {
        DWORD transparentColor = 0x80FF0000;  // bug
        window->setColor(Qt::transparent);
        DwmSetWindowAttribute(hwnd, DWMWA_CAPTION_COLOR, &transparentColor, sizeof(transparentColor));

        DWORD corner = 2;
        DwmSetWindowAttribute(hwnd, 33 /*DWMWA_WINDOW_CORNER_PREFERENCE*/, &corner, sizeof(corner));

        DWORD backdrop = 4 ;
        DwmSetWindowAttribute(hwnd, 33 /*DWMWA_SYSTEMBACKDROP_TYPE*/, &backdrop, sizeof(backdrop));

        BOOL micaVal = TRUE;
        DwmSetWindowAttribute(hwnd, 4 /*DWMWA_MICA_EFFECT*/, &micaVal, sizeof(micaVal));
    }
    // MARGINS margins;
    // margins.cxLeftWidth   = 5;   // 左边可拖动宽度
    // margins.cxRightWidth  = 5;   // 右边可拖动宽度
    // margins.cyTopHeight   = 40;  // 顶部标题栏高度
    // margins.cyBottomHeight= 5;   // 底部可缩放区域
    // DwmExtendFrameIntoClientArea(hwnd, &margins);
}
#endif

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv); // 初始化 Qt GUI 应用程序，处理事件循环、窗口管理等

    QQuickStyle::setStyle("Basic"); // 设置系统样式

    QQmlApplicationEngine engine;   // 实例对象 用于加载 QML 文件，创建 QML 界面。
    const QUrl url(QStringLiteral("qrc:/CloudMusic/main.qml"));
    //                                                                         这里用 lambda 捕获 engine 和 url，方便在信号回调里访问。
    QObject::connect(&engine, &QQmlApplicationEngine::objectCreated, &app, [&engine, url](QObject *obj, const QUrl &objUrl)
                     {
                         if (!obj && objUrl == url) // 检查 objectCreated 信号 如果加载失败（obj == nullptr），程序直接退出。
                             QCoreApplication::exit(-1);
#ifdef Q_OS_WINDOWS
                         // 遍历 rootObjects，应用 Mica + 圆角 + 边缘缩放
                         const auto roots = engine.rootObjects(); // 拷贝到本地变量，避免 range-loop detach
                         for (QObject* o : roots) {
                             if (auto window = qobject_cast<QQuickWindow*>(o)) {
                                 // window->setFlags(Qt::Window | Qt::CustomizeWindowHint | Qt::WindowMinMaxButtonsHint);
                                 applyWin11Mica(window, 10);
                             }
                         }
#endif
                     }, Qt::QueuedConnection);

    engine.load(url);

    return app.exec();
}
