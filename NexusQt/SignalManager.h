#ifndef SIGNALMANAGER_H
#define SIGNALMANAGER_H

#include <QObject>
#include <QQmlEngine>

/**
 * @brief 全局信号管理器 - C++ 单例模式
 * @details 用于解耦组件间的通信，支持全局事件分发
 * 
 * 使用方式：
 * QML: SignalManager.requestNavigate("button")
 * QML: Connections { target: SignalManager; onNavigateToPage: ... }
 */
class SignalManager : public QObject
{
    Q_OBJECT
    QML_ELEMENT          // Qt 6 自动注册到 QML
    QML_SINGLETON        // 标记为单例

public:
    // ==================== 单例实例管理 ====================
    
    /**
     * @brief 获取单例实例（C++ 端使用）
     * @return 全局唯一的 SignalManager 实例
     */
    static SignalManager *instance();
    
    /**
     * @brief QML 单例创建函数（由 Qt QML 引擎调用）
     * @param qmlEngine QML 引擎指针
     * @param jsEngine JavaScript 引擎指针
     * @return 全局唯一的 SignalManager 实例
     */
    static SignalManager *create(QQmlEngine *qmlEngine, QJSEngine *jsEngine);

signals:
    // ==================== 页面导航相关信号 ====================
    
    /**
     * @brief 页面导航信号
     * @param pageName 目标页面名称（如 "button", "textfield" 等）
     */
    void navigateToPage(const QString &pageName);
    
    /**
     * @brief 返回上一页信号
     */
    void navigateBack();
    
    // ==================== 主题相关信号 ====================
    
    /**
     * @brief 主题切换信号
     * @param themeName 主题名称（如 "light", "dark" 等）
     */
    void themeChanged(const QString &themeName);
    
    // ==================== 通知相关信号 ====================
    
    /**
     * @brief 显示通知信号
     * @param message 通知消息内容
     * @param type 通知类型（"info", "success", "warning", "error"）
     */
    void showNotification(const QString &message, const QString &type);
    
    // ==================== 数据相关信号 ====================
    
    /**
     * @brief 数据刷新信号
     * @param dataType 数据类型标识
     */
    void dataRefresh(const QString &dataType);
    
    /**
     * @brief 数据加载完成信号
     * @param dataType 数据类型标识
     * @param success 是否成功
     */
    void dataLoaded(const QString &dataType, bool success);

public slots:
    // ==================== 工具函数（QML 可调用）====================
    
    /**
     * @brief 请求导航到指定页面（带日志）
     * @param pageName 目标页面名称
     */
    void requestNavigate(const QString &pageName);
    
    /**
     * @brief 发送通知（带日志）
     * @param message 通知消息
     * @param type 通知类型，默认为 "info"
     */
    void notify(const QString &message, const QString &type = "info");
    
    /**
     * @brief 切换主题（带日志）
     * @param themeName 主题名称
     */
    void switchTheme(const QString &themeName);
    
    /**
     * @brief 刷新数据（带日志）
     * @param dataType 数据类型
     */
    void refresh(const QString &dataType);

private:
    /**
     * @brief 私有构造函数（单例模式）
     * @param parent 父对象指针
     */
    explicit SignalManager(QObject *parent = nullptr);
    
    /**
     * @brief 禁用拷贝构造函数
     */
    SignalManager(const SignalManager &) = delete;
    
    /**
     * @brief 禁用赋值操作符
     */
    SignalManager &operator=(const SignalManager &) = delete;
    
    /**
     * @brief 单例实例指针
     */
    static SignalManager *s_instance;
};

#endif // SIGNALMANAGER_H

