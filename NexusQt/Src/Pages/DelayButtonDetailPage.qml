import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

// DelayButton 组件详情页
Rectangle {
    id: delayButtonDetailPage
    color: "#ffffff"

    ScrollView {
        anchors.fill: parent
        anchors.margins: 30
        clip: true

        // 调整滚动条样式
        ScrollBar.vertical.policy: ScrollBar.AsNeeded
        ScrollBar.vertical.interactive: true

        // 优化滚动性能
        contentWidth: availableWidth

        // 调整滚动速度
        Component.onCompleted: {
            var flickableItem = contentItem
            if (flickableItem) {
                flickableItem.flickDeceleration = 1500
                flickableItem.maximumFlickVelocity = 3000
                flickableItem.boundsBehavior = Flickable.StopAtBounds
            }
        }

        ColumnLayout {
            width: delayButtonDetailPage.width - 60
            spacing: 30

            // ==================== 顶部导航 ====================
            // 面包屑导航
            Label {
                text: "基础控件 > 按钮类 > DelayButton"
                font.pixelSize: 14
                color: "#999999"
            }

            // 标题
            Label {
                text: "DelayButton 延迟按钮"
                font.pixelSize: 32
                font.bold: true
                color: "#333333"
            }

            // ==================== 介绍区域 ====================
            Rectangle {
                Layout.fillWidth: true
                implicitHeight: introColumn.implicitHeight + 40
                color: "#f8f9fa"
                radius: 8

                ColumnLayout {
                    id: introColumn
                    width: parent.width - 40
                    x: 20
                    y: 20
                    spacing: 15

                    Label {
                        text: "简介"
                        font.pixelSize: 18
                        font.bold: true
                        color: "#333333"
                    }

                    Text {
                        Layout.fillWidth: true
                        text: "DelayButton 是一个延迟确认按钮控件，需要用户长按一段时间才会触发。它通过进度条动画提供视觉反馈，防止误操作。非常适合用于删除、重置等需要二次确认的危险操作。"
                        wrapMode: Text.WordWrap
                        font.pixelSize: 14
                        color: "#666666"
                        lineHeight: 1.6
                    }
                }
            }

            // ==================== 继承关系 ====================
            Rectangle {
                Layout.fillWidth: true
                implicitHeight: inheritColumn.implicitHeight + 30
                color: "#e3f2fd"
                radius: 8
                border.color: "#2196f3"
                border.width: 1

                ColumnLayout {
                    id: inheritColumn
                    width: parent.width - 30
                    x: 15
                    y: 15
                    spacing: 8

                    RowLayout {
                        spacing: 10

                        Label {
                            text: "📦"
                            font.pixelSize: 16
                        }

                        Label {
                            text: "继承关系"
                            font.pixelSize: 15
                            font.bold: true
                            color: "#1976d2"
                        }
                    }

                    Label {
                        text: "DelayButton → AbstractButton → Control → Item"
                        font.family: "Consolas"
                        font.pixelSize: 13
                        color: "#555555"
                        Layout.leftMargin: 26
                    }
                }
            }

            // ==================== 核心属性 ====================
            Rectangle {
                Layout.fillWidth: true
                implicitHeight: propsColumn.implicitHeight + 30
                color: "#fff3e0"
                radius: 8

                ColumnLayout {
                    id: propsColumn
                    width: parent.width - 30
                    x: 15
                    y: 15
                    spacing: 12

                    Label {
                        text: "⚙️ 核心属性"
                        font.pixelSize: 16
                        font.bold: true
                        color: "#e65100"
                    }

                    GridLayout {
                        Layout.fillWidth: true
                        columns: 2
                        rowSpacing: 8
                        columnSpacing: 15

                        Label { text: "delay"; font.family: "Consolas"; font.pixelSize: 12; color: "#d84315" }
                        Label { text: "触发延迟时间（毫秒），默认 3000"; font.pixelSize: 13; color: "#555" }

                        Label { text: "progress"; font.family: "Consolas"; font.pixelSize: 12; color: "#d84315" }
                        Label { text: "当前进度 (0.0 - 1.0)"; font.pixelSize: 13; color: "#555" }

                        Label { text: "activated()"; font.family: "Consolas"; font.pixelSize: 12; color: "#d84315" }
                        Label { text: "延迟完成后触发的信号"; font.pixelSize: 13; color: "#555" }
                    }
                }
            }

            // ==================== 常用信号 ====================
            Rectangle {
                Layout.fillWidth: true
                implicitHeight: signalsColumn.implicitHeight + 30
                color: "#f3e5f5"
                radius: 8

                ColumnLayout {
                    id: signalsColumn
                    width: parent.width - 30
                    x: 15
                    y: 15
                    spacing: 12

                    Label {
                        text: "📡 常用信号"
                        font.pixelSize: 16
                        font.bold: true
                        color: "#6a1b9a"
                    }

                    GridLayout {
                        Layout.fillWidth: true
                        columns: 2
                        rowSpacing: 8
                        columnSpacing: 15

                        Label { text: "activated()"; font.family: "Consolas"; font.pixelSize: 12; color: "#7b1fa2" }
                        Label { text: "延迟完成，操作确认"; font.pixelSize: 13; color: "#555" }

                        Label { text: "pressed()"; font.family: "Consolas"; font.pixelSize: 12; color: "#7b1fa2" }
                        Label { text: "鼠标按下，开始计时"; font.pixelSize: 13; color: "#555" }

                        Label { text: "released()"; font.family: "Consolas"; font.pixelSize: 12; color: "#7b1fa2" }
                        Label { text: "鼠标释放，取消操作"; font.pixelSize: 13; color: "#555" }

                        Label { text: "progressChanged()"; font.family: "Consolas"; font.pixelSize: 12; color: "#7b1fa2" }
                        Label { text: "进度值改变"; font.pixelSize: 13; color: "#555" }
                    }
                }
            }

            // 分割线
            Rectangle {
                Layout.fillWidth: true
                height: 2
                color: "#e0e0e0"
            }

            // ==================== 样式示例标题 ====================
            Label {
                text: "样式示例"
                font.pixelSize: 24
                font.bold: true
                color: "#333333"
            }

            // ==================== 样式示例网格 ====================
            Grid {
                Layout.fillWidth: true
                columns: 2
                spacing: 20

                // 示例 1: 基础延迟按钮
                DelayButtonStyleExample {
                    width: (delayButtonDetailPage.width - 60 - 20) / 2
                    title: "基础延迟按钮"
                    description: "默认延迟 3 秒，长按按钮直到进度条填满"

                    demoContent: Column {
                        spacing: 10
                        anchors.centerIn: parent

                        DelayButton {
                            text: "长按确认"
                            width: 140
                            height: 40

                            onActivated: {
                                console.log("延迟按钮已激活")
                                resultLabel1.text = "✅ 操作已确认！"
                                resultLabel1.color = "#4caf50"
                            }

                            onProgressChanged: {
                                resultLabel1.text = "进度: " + Math.round(progress * 100) + "%"
                                resultLabel1.color = "#2196f3"
                            }
                        }

                        Label {
                            id: resultLabel1
                            text: "请长按按钮"
                            font.pixelSize: 12
                            color: "#999999"
                            anchors.horizontalCenter: parent.horizontalCenter
                        }
                    }

                    code: `DelayButton {
    text: "长按确认"
    delay: 3000  // 3 秒延迟
    
    onActivated: {
        console.log("操作已确认")
    }
    
    onProgressChanged: {
        console.log("进度:", progress)
    }
}`
                }

                // 示例 2: 自定义延迟时间
                DelayButtonStyleExample {
                    width: (delayButtonDetailPage.width - 60 - 20) / 2
                    title: "自定义延迟时间"
                    description: "可以设置不同的延迟时间（1秒、3秒、5秒）"

                    demoContent: Row {
                        spacing: 10
                        anchors.centerIn: parent

                        DelayButton {
                            text: "1秒"
                            delay: 1000
                            width: 80
                            height: 36

                            onActivated: {
                                console.log("1秒按钮激活")
                            }
                        }

                        DelayButton {
                            text: "3秒"
                            delay: 3000
                            width: 80
                            height: 36

                            onActivated: {
                                console.log("3秒按钮激活")
                            }
                        }

                        DelayButton {
                            text: "5秒"
                            delay: 5000
                            width: 80
                            height: 36

                            onActivated: {
                                console.log("5秒按钮激活")
                            }
                        }
                    }

                    code: `// 1 秒延迟
DelayButton {
    text: "1秒"
    delay: 1000
}

// 3 秒延迟
DelayButton {
    text: "3秒"
    delay: 3000
}

// 5 秒延迟
DelayButton {
    text: "5秒"
    delay: 5000
}`
                }

                // 示例 3: 危险操作确认
                DelayButtonStyleExample {
                    width: (delayButtonDetailPage.width - 60 - 20) / 2
                    title: "危险操作确认"
                    description: "用红色警示，适合删除、重置等危险操作"

                    demoContent: Column {
                        spacing: 10
                        anchors.centerIn: parent

                        DelayButton {
                            id: deleteBtn
                            text: "删除数据"
                            delay: 2000
                            width: 140
                            height: 40

                            background: Rectangle {
                                color: parent.pressed ? "#c62828" : (parent.hovered ? "#e53935" : "#f44336")
                                radius: 4

                                Rectangle {
                                    width: parent.width * parent.progress
                                    height: parent.height
                                    color: "#b71c1c"
                                    radius: parent.radius
                                }
                            }

                            contentItem: Text {
                                text: parent.text
                                font: parent.font
                                color: "#ffffff"
                                horizontalAlignment: Text.AlignHCenter
                                verticalAlignment: Text.AlignVCenter
                            }

                            onActivated: {
                                resultLabel3.text = "❌ 数据已删除"
                                resultLabel3.color = "#f44336"
                            }

                            onReleased: {
                                if (progress < 1.0) {
                                    resultLabel3.text = "操作已取消"
                                    resultLabel3.color = "#999999"
                                }
                            }
                        }

                        Label {
                            id: resultLabel3
                            text: "请长按确认删除"
                            font.pixelSize: 12
                            color: "#999999"
                            anchors.horizontalCenter: parent.horizontalCenter
                        }
                    }

                    code: `DelayButton {
    text: "删除数据"
    delay: 2000
    
    background: Rectangle {
        color: parent.pressed ? "#c62828" : 
               (parent.hovered ? "#e53935" : "#f44336")
        radius: 4
        
        // 进度指示器
        Rectangle {
            width: parent.width * parent.progress
            height: parent.height
            color: "#b71c1c"
            radius: parent.radius
        }
    }
    
    contentItem: Text {
        text: parent.text
        font: parent.font
        color: "#ffffff"
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
    }
    
    onActivated: {
        console.log("确认删除")
    }
}`
                }

                // 示例 4: 自定义进度样式
                DelayButtonStyleExample {
                    width: (delayButtonDetailPage.width - 60 - 20) / 2
                    title: "自定义进度样式"
                    description: "可以自定义进度条的颜色和效果"

                    demoContent: Row {
                        spacing: 15
                        anchors.centerIn: parent

                        // 渐变进度
                        DelayButton {
                            text: "渐变"
                            delay: 2000
                            width: 100
                            height: 40

                            background: Rectangle {
                                color: "#e0e0e0"
                                radius: 6

                                Rectangle {
                                    width: parent.width * parent.progress
                                    height: parent.height
                                    radius: parent.radius

                                    gradient: Gradient {
                                        orientation: Gradient.Horizontal
                                        GradientStop { position: 0.0; color: "#4caf50" }
                                        GradientStop { position: 1.0; color: "#8bc34a" }
                                    }
                                }
                            }

                            onActivated: {
                                console.log("渐变按钮激活")
                            }
                        }

                        // 圆角进度
                        DelayButton {
                            text: "圆角"
                            delay: 2000
                            width: 100
                            height: 40

                            background: Rectangle {
                                color: "#e0e0e0"
                                radius: 20

                                Rectangle {
                                    width: parent.width * parent.progress
                                    height: parent.height
                                    color: "#2196f3"
                                    radius: parent.radius
                                }
                            }

                            onActivated: {
                                console.log("圆角按钮激活")
                            }
                        }
                    }

                    code: `// 渐变进度
DelayButton {
    text: "渐变"
    delay: 2000
    
    background: Rectangle {
        color: "#e0e0e0"
        radius: 6
        
        Rectangle {
            width: parent.width * parent.progress
            height: parent.height
            radius: parent.radius
            
            gradient: Gradient {
                orientation: Gradient.Horizontal
                GradientStop { position: 0.0; color: "#4caf50" }
                GradientStop { position: 1.0; color: "#8bc34a" }
            }
        }
    }
}`
                }

                // 示例 5: 带文本反馈
                DelayButtonStyleExample {
                    width: (delayButtonDetailPage.width - 60 - 20) / 2
                    title: "带文本反馈"
                    description: "根据进度动态改变按钮文本"

                    demoContent: Column {
                        spacing: 10
                        anchors.centerIn: parent

                        DelayButton {
                            id: textFeedbackBtn
                            text: getProgressText()
                            delay: 3000
                            width: 160
                            height: 40

                            function getProgressText() {
                                if (progress === 0) return "长按提交"
                                if (progress < 0.3) return "继续按住..."
                                if (progress < 0.6) return "快完成了..."
                                if (progress < 0.9) return "马上就好！"
                                return "完成！"
                            }

                            onProgressChanged: {
                                text = getProgressText()
                            }

                            onActivated: {
                                resultLabel5.text = "✅ 提交成功！"
                                resultLabel5.color = "#4caf50"
                            }

                            onReleased: {
                                if (progress < 1.0) {
                                    text = "长按提交"
                                    resultLabel5.text = "请重新长按"
                                    resultLabel5.color = "#999999"
                                }
                            }
                        }

                        Label {
                            id: resultLabel5
                            text: "长按按钮查看效果"
                            font.pixelSize: 12
                            color: "#999999"
                            anchors.horizontalCenter: parent.horizontalCenter
                        }
                    }

                    code: `DelayButton {
    id: submitBtn
    text: getProgressText()
    delay: 3000
    
    function getProgressText() {
        if (progress === 0) return "长按提交"
        if (progress < 0.3) return "继续按住..."
        if (progress < 0.6) return "快完成了..."
        if (progress < 0.9) return "马上就好！"
        return "完成！"
    }
    
    onProgressChanged: {
        text = getProgressText()
    }
    
    onActivated: {
        console.log("提交成功")
    }
    
    onReleased: {
        if (progress < 1.0) {
            text = "长按提交"
        }
    }
}`
                }

                // 示例 6: 禁用状态
                DelayButtonStyleExample {
                    width: (delayButtonDetailPage.width - 60 - 20) / 2
                    title: "禁用状态"
                    description: "设置 enabled: false 禁用按钮"

                    demoContent: Row {
                        spacing: 15
                        anchors.centerIn: parent

                        DelayButton {
                            text: "正常状态"
                            delay: 2000
                            width: 110
                            height: 36
                            enabled: true
                        }

                        DelayButton {
                            text: "禁用状态"
                            delay: 2000
                            width: 110
                            height: 36
                            enabled: false
                        }
                    }

                    code: `// 正常状态
DelayButton {
    text: "正常状态"
    delay: 2000
    enabled: true
}

// 禁用状态
DelayButton {
    text: "禁用状态"
    delay: 2000
    enabled: false
}`
                }
            }

            // 底部留白
            Item { Layout.preferredHeight: 50 }
        }
    }

    // ==================== 样式示例组件 ====================
    component DelayButtonStyleExample: Rectangle {
        property string title: ""
        property string description: ""
        property string code: ""
        property Item demoContent
        property bool codeExpanded: false

        implicitHeight: contentColumn.implicitHeight + 30
        color: "#ffffff"
        radius: 8
        border.color: "#e0e0e0"
        border.width: 1

        ColumnLayout {
            id: contentColumn
            width: parent.width - 30
            x: 15
            y: 15
            spacing: 12

            // 标题
            Label {
                text: title
                font.pixelSize: 16
                font.bold: true
                color: "#333333"
            }

            // 描述
            Label {
                Layout.fillWidth: true
                text: description
                wrapMode: Text.WordWrap
                font.pixelSize: 13
                color: "#666666"
                lineHeight: 1.4
            }

            // 分割线
            Rectangle {
                Layout.fillWidth: true
                height: 1
                color: "#f0f0f0"
            }

            // 演示区域
            Rectangle {
                Layout.fillWidth: true
                Layout.preferredHeight: 120
                color: "#fafafa"
                radius: 4

                Item {
                    anchors.fill: parent
                    children: [demoContent]

                    Component.onCompleted: {
                        if (demoContent) {
                            demoContent.parent = this
                        }
                    }
                }
            }

            // 按钮组
            RowLayout {
                spacing: 8

                Button {
                    text: codeExpanded ? "隐藏代码 ▲" : "查看代码 ▼"
                    flat: true
                    font.pixelSize: 12

                    background: Rectangle {
                        color: parent.pressed ? "#e0e0e0" : (parent.hovered ? "#f0f0f0" : "transparent")
                        radius: 4
                    }

                    onClicked: codeExpanded = !codeExpanded
                }

                Button {
                    text: "复制代码"
                    flat: true
                    font.pixelSize: 12

                    background: Rectangle {
                        color: parent.pressed ? "#e0e0e0" : (parent.hovered ? "#f0f0f0" : "transparent")
                        radius: 4
                    }

                    onClicked: {
                        // TODO: 实现复制到剪贴板
                        console.log("复制代码:", code)
                    }
                }
            }

            // 代码区域
            Rectangle {
                id: codeArea
                Layout.fillWidth: true
                Layout.preferredHeight: codeExpanded ? codeText.implicitHeight + 30 : 0
                visible: codeExpanded
                color: "#1e1e1e"
                radius: 4
                clip: true

                Behavior on Layout.preferredHeight {
                    NumberAnimation { duration: 200; easing.type: Easing.OutQuad }
                }

                Label {
                    id: codeText
                    width: parent.width - 30
                    x: 15
                    y: 15
                    text: code
                    font.family: "Consolas"
                    font.pixelSize: 11
                    color: "#d4d4d4"
                    wrapMode: Text.Wrap
                }
            }
        }
    }
}

