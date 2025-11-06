#include "SignalManager.h"
#include <QDebug>

// 初始化静态成员变量
SignalManager *SignalManager::s_instance = nullptr;

SignalManager::SignalManager(QObject *parent)
    : QObject(parent)
{
    qDebug() << "[SignalManager] 单例实例已创建";
}

SignalManager *SignalManager::instance()
{
    if (!s_instance) {
        s_instance = new SignalManager();
    }
    return s_instance;
}

SignalManager *SignalManager::create(QQmlEngine *qmlEngine, QJSEngine *jsEngine)
{
    Q_UNUSED(qmlEngine)
    Q_UNUSED(jsEngine)
    
    // 返回全局唯一实例
    SignalManager *manager = instance();
    
    // 设置 QML 引擎的所有权为 C++，防止 QML 引擎删除单例
    QQmlEngine::setObjectOwnership(manager, QQmlEngine::CppOwnership);
    
    return manager;
}

// ==================== 工具函数实现 ====================

void SignalManager::requestNavigate(const QString &pageName)
{
    qDebug() << "[SignalManager] 导航请求:" << pageName;
    emit navigateToPage(pageName);
}

void SignalManager::notify(const QString &message, const QString &type)
{
    qDebug() << "[SignalManager] 发送通知:" << message << "| 类型:" << type;
    emit showNotification(message, type);
}

void SignalManager::switchTheme(const QString &themeName)
{
    qDebug() << "[SignalManager] 切换主题:" << themeName;
    emit themeChanged(themeName);
}

void SignalManager::refresh(const QString &dataType)
{
    qDebug() << "[SignalManager] 刷新数据:" << dataType;
    emit dataRefresh(dataType);
}

