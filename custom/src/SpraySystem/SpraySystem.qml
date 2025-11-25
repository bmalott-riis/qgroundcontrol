import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QGroundControl.Controls

Item {
    id: root
    anchors.fill: parent

    property int largeLabelWidth: 236
    property int mediumLabelWidth: 160
    property int smallLabelWidth: 140
    property int extraSmallLabelWidth: 120
    property int mediumTextFieldWidth: 80
    property int smallTextFieldWidth: 60
    property int maxContentWidth: 600

    property int presetMinutes: 0
    property int presetSeconds: 0

    property int sprayPercentA: 50
    property int sprayPercentB: 50

    QGCFlickable {
        id: flick
        anchors.fill: parent
        clip: true
        contentWidth: width
        contentHeight: contentWrapper.implicitHeight

        Item {
            id: contentWrapper
            width: Math.min(root.width - 32, root.maxContentWidth)
            implicitHeight: mainLayout.implicitHeight

            ColumnLayout {
                id: mainLayout
                anchors.fill: parent
                anchors.margins: 16
                spacing: 24

                // =========================
                // Sprayer/Granular Setup
                // =========================
                ColumnLayout {
                    Layout.fillWidth: true
                    spacing: 8

                    ColumnLayout {
                        Layout.fillWidth: true
                        spacing: 4

                        QGCLabel {
                            text: qsTr("Sprayer/Granular Setup")
                            font.bold: true
                        }

                        Rectangle {
                            Layout.fillWidth: true
                            height: 1
                            color: "#808080"
                        }
                    }

                    RowLayout {
                        Layout.fillWidth: true
                        spacing: 8

                        QGCLabel {
                            text: qsTr("Equipment Type")
                            Layout.alignment: Qt.AlignVCenter
                            Layout.preferredWidth: mediumLabelWidth
                        }

                        ComboBox {
                            Layout.fillWidth: true
                            model: [qsTr("Adulticide")]
                        }
                    }

                    RowLayout {
                        Layout.fillWidth: true
                        spacing: 8

                        QGCLabel {
                            text: qsTr("Material Preset")
                            Layout.alignment: Qt.AlignVCenter
                            Layout.preferredWidth: mediumLabelWidth
                        }

                        ComboBox {
                            Layout.fillWidth: true
                            model: [qsTr("Preset 1")]
                        }
                    }

                    RowLayout {
                        Layout.fillWidth: true
                        spacing: 8
                        Layout.topMargin: 4

                        QGCButton {
                            text: qsTr("Add New Preset")
                            Layout.preferredWidth: 140
                        }

                        QGCButton {
                            text: qsTr("Remove Preset")
                            Layout.preferredWidth: 140
                        }

                        Item { Layout.fillWidth: true }
                    }

                    RowLayout {
                        Layout.fillWidth: true
                        spacing: 16

                        RowLayout {
                            spacing: 8
                            Layout.fillWidth: true

                            QGCLabel {
                                text: qsTr("Chemical")
                                Layout.preferredWidth: mediumLabelWidth
                                Layout.alignment: Qt.AlignVCenter
                            }

                            TextField {
                                Layout.fillWidth: true
                            }
                        }

                        RowLayout {
                            spacing: 8
                            Layout.fillWidth: true

                            QGCLabel {
                                text: qsTr("EPA #")
                                Layout.preferredWidth: mediumLabelWidth
                                Layout.alignment: Qt.AlignVCenter
                            }

                            TextField {
                                Layout.fillWidth: true
                            }
                        }
                    }

                    RowLayout {
                        Layout.fillWidth: true
                        spacing: 8

                        QGCLabel {
                            text: qsTr("Chemical per acre")
                            Layout.preferredWidth: mediumLabelWidth
                            Layout.alignment: Qt.AlignVCenter
                        }

                        TextField {
                            Layout.fillWidth: true
                        }
                    }
                }

                // =========================
                // Preset Settings
                // =========================
                ColumnLayout {
                    Layout.fillWidth: true
                    spacing: 8

                    ColumnLayout {
                        Layout.fillWidth: true
                        spacing: 4

                        QGCLabel {
                            text: qsTr("Preset Settings")
                            font.bold: true
                        }

                        Rectangle {
                            Layout.fillWidth: true
                            height: 1
                            color: "#808080"
                        }
                    }

                    RowLayout {
                        Layout.fillWidth: true
                        spacing: 16

                        RowLayout {
                            Layout.fillWidth: true
                            spacing: 8

                            QGCLabel {
                                text: qsTr("Swath Width")
                                Layout.preferredWidth: mediumLabelWidth
                                Layout.alignment: Qt.AlignVCenter
                            }

                            TextField {
                                Layout.fillWidth: true
                            }
                        }

                        RowLayout {
                            Layout.fillWidth: true
                            spacing: 8

                            QGCLabel {
                                text: qsTr("Height")
                                Layout.preferredWidth: mediumLabelWidth
                                Layout.alignment: Qt.AlignVCenter
                            }

                            TextField {
                                Layout.fillWidth: true
                            }
                        }
                    }

                    RowLayout {
                        Layout.fillWidth: true
                        spacing: 16

                        RowLayout {
                            Layout.fillWidth: true
                            spacing: 8

                            QGCLabel {
                                text: qsTr("Application Speed")
                                Layout.preferredWidth: mediumLabelWidth
                                Layout.alignment: Qt.AlignVCenter
                            }

                            TextField {
                                Layout.fillWidth: true
                            }
                        }

                        RowLayout {
                            Layout.fillWidth: true
                            spacing: 8

                            QGCLabel {
                                text: qsTr("Rate per Acre")
                                Layout.preferredWidth: mediumLabelWidth
                                Layout.alignment: Qt.AlignVCenter
                            }

                            TextField {
                                Layout.fillWidth: true
                            }
                        }
                    }

                    RowLayout {
                        spacing: 8
                        Layout.fillWidth: true

                        QGCLabel {
                            text: qsTr("Application Timer")
                            Layout.preferredWidth: mediumLabelWidth
                            Layout.alignment: Qt.AlignVCenter
                        }

                        RowLayout {
                            spacing: 8

                            TextField {
                                id: timerMinutes
                                Layout.preferredWidth: smallTextFieldWidth
                                readOnly: true
                                text: root.presetMinutes.toString()
                                enabled: false
                            }

                            QGCLabel {
                                text: qsTr("Minutes")
                                Layout.preferredWidth: extraSmallLabelWidth
                                Layout.alignment: Qt.AlignVCenter
                            }
                        }

                        RowLayout {
                            spacing: 4

                            TextField {
                                id: timerSeconds
                                Layout.preferredWidth: smallTextFieldWidth
                                readOnly: true
                                text: root.presetSeconds.toString()
                                enabled: false
                            }

                            QGCLabel {
                                text: qsTr("Seconds")
                                Layout.preferredWidth: extraSmallLabelWidth
                                Layout.alignment: Qt.AlignVCenter
                            }
                        }

                        Item { Layout.fillWidth: true }
                    }

                    RowLayout {
                        Layout.fillWidth: true
                        spacing: 8

                        CheckBox {
                            id: autoStartCheck
                        }

                        QGCLabel {
                            text: qsTr("Advanced Editing")
                            Layout.preferredWidth: mediumLabelWidth
                            Layout.alignment: Qt.AlignVCenter
                        }

                        Item { Layout.fillWidth: true }
                    }

                    RowLayout {
                        Layout.fillWidth: true
                        spacing: 16

                        RowLayout {
                            Layout.fillWidth: true
                            spacing: 8

                            QGCLabel {
                                text: qsTr("# of Nozzles")
                                Layout.preferredWidth: mediumLabelWidth
                                Layout.alignment: Qt.AlignVCenter
                            }

                            TextField {
                                Layout.fillWidth: true
                            }
                        }

                        RowLayout {
                            Layout.fillWidth: true
                            spacing: 8

                            QGCLabel {
                                text: qsTr("Oz/Min")
                                Layout.preferredWidth: mediumLabelWidth
                                Layout.alignment: Qt.AlignVCenter
                            }

                            TextField {
                                Layout.fillWidth: true
                                readOnly: true
                                text: "0"   // TODO: bind to your calculation
                                horizontalAlignment: TextInput.AlignHCenter
                                enabled: false
                            }
                        }
                    }
                }

                // =========================
                // Sprayer Configuration
                // =========================
                ColumnLayout {
                    Layout.fillWidth: true
                    spacing: 8

                    ColumnLayout {
                        Layout.fillWidth: true
                        spacing: 4

                        QGCLabel {
                            text: qsTr("Sprayer Configuration")
                            font.bold: true
                        }

                        Rectangle {
                            Layout.fillWidth: true
                            height: 1
                            color: "#808080"
                        }
                    }

                    QGCLabel {
                        text: qsTr("** Pumps referenced from back of UAS **")
                        color: "red"
                        wrapMode: Text.WordWrap
                        Layout.fillWidth: true
                    }

                    RowLayout {
                        Layout.fillWidth: true
                        spacing: 8

                        QGCLabel {
                            text: qsTr("Back-Left Pump Active Power Level")
                            Layout.preferredWidth: largeLabelWidth
                            Layout.alignment: Qt.AlignVCenter
                        }

                        TextField {
                            id: leftPercentField
                            Layout.preferredWidth: mediumTextFieldWidth
                            readOnly: true
                            text: root.sprayPercentA + " %"
                            horizontalAlignment: TextInput.AlignHCenter
                            enabled: false
                        }
                    }

                    RowLayout {
                        Layout.fillWidth: true
                        spacing: 8

                        Slider {
                            id: leftSlider
                            Layout.fillWidth: true
                            from: 0
                            to: 100
                            value: root.sprayPercentA
                            onValueChanged: root.sprayPercentA = Math.round(value)
                        }
                    }

                    RowLayout {
                        Layout.fillWidth: true
                        spacing: 8

                        QGCLabel {
                            text: qsTr("Back-Right Pump Active Power Level")
                            Layout.preferredWidth: largeLabelWidth
                            Layout.alignment: Qt.AlignVCenter
                        }

                        TextField {
                            id: rightPercentField
                            Layout.preferredWidth: mediumTextFieldWidth
                            readOnly: true
                            text: root.sprayPercentB + " %"
                            horizontalAlignment: TextInput.AlignHCenter
                            enabled: false
                        }
                    }

                    RowLayout {
                        Layout.fillWidth: true
                        spacing: 8

                        Slider {
                            id: rightSlider
                            Layout.fillWidth: true
                            from: 0
                            to: 100
                            value: root.sprayPercentB
                            onValueChanged: root.sprayPercentB = Math.round(value)
                        }
                    }
                }

                Item { Layout.fillHeight: true }
            }
        }
    }
}
