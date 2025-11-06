import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

// 标题栏
Rectangle {
    id: titleBar
    color: "#ffffff"
    
    // 窗口对象引用
    property var targetWindow: null

    // 底部分割线
    Rectangle {
        anchors.bottom: parent.bottom
        width: parent.width
        height: 1
        color: "#e0e0e0"
    }

    RowLayout {
        anchors.fill: parent
        anchors.leftMargin: 20
        anchors.rightMargin: 20
        spacing: 20

        // 左侧 - 项目名称
        Label {
            text: "NexusQt"
            font.pixelSize: 20
            font.bold: true
            color: "#333333"
            Layout.alignment: Qt.AlignVCenter
        }

        // 中间 - 搜索框
        TextField {
            id: searchField
            Layout.fillWidth: true
            Layout.preferredHeight: 36
            Layout.alignment: Qt.AlignVCenter
            placeholderText: "🔍 搜索组件..."
            
            background: Rectangle {
                color: "#f5f5f5"
                radius: 8
                border.color: searchField.activeFocus ? "#2196F3" : "transparent"
                border.width: 2
            }
        }


        // 设置按钮
        Button {

            flat: true
            Layout.preferredWidth: 36
            Layout.preferredHeight: 36

            Image {
                height: 20
                width: 20
                anchors.centerIn: parent
                source:"qrc:/img/Resources/setting.png"
            }

            background: Rectangle {
                color: parent.hovered ? "#f0f0f0" : "transparent"
                radius: 6
            }
        }

        // 右侧工具栏
        RowLayout {
            spacing: 10
            Layout.alignment: Qt.AlignVCenter

            // 最小化按钮
            Button {
                flat: true
                Layout.preferredHeight: 36
                Layout.preferredWidth: 36

                Image {
                    height: 20
                    width: 20
                    anchors.centerIn: parent
                    source:"qrc:/img/Resources/min.png"
                }

                background: Rectangle {
                    color: parent.hovered ? "#f0f0f0" : "transparent"
                    radius: 6
                }
                
                onClicked: {
                    if (targetWindow) {
                        targetWindow.showMinimized()
                    }
                }
            }

            // 最大化/还原按钮
            Button {
                flat: true
                Layout.preferredHeight: 36
                Layout.preferredWidth: 36

                Image {
                    height: 20
                    width: 20
                    anchors.centerIn: parent
                    source:"qrc:/img/Resources/max.png"
                }
                
                background: Rectangle {
                    color: parent.hovered ? "#f0f0f0" : "transparent"
                    radius: 6
                }
                
                onClicked: {
                    if (targetWindow) {
                        if (targetWindow.visibility === Window.Maximized) {
                            targetWindow.showNormal()
                        } else {
                            targetWindow.showMaximized()
                        }
                    }
                }
            }

            // 关闭按钮
            Button {
                flat: true
                Layout.preferredHeight: 36
                Layout.preferredWidth: 36

                Image {
                    height: 20
                    width: 20
                    anchors.centerIn: parent
                    source:"qrc:/img/Resources/close.png"
                }
                
                background: Rectangle {
                    color: parent.hovered ? "#ff5252" : "transparent"
                    radius: 6
                }
                
                onClicked: {
                    if (targetWindow) {
                        targetWindow.close()
                    }
                }
            }

        }
    }
}
