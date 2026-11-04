import QtQuick
import QtQuick.Controls
import Qt5Compat.GraphicalEffects

import Quickshell.Services.UPower
import Quickshell.Io
import Quickshell

Item {
    id: batteryPill

    Rectangle {
        id: batteryMask
        anchors.fill: parent
        radius: 3
        visible: false
    }

    function getBattery(): UPowerDevice {
        for (var device of UPower.devices.values) {
            if (device.isLaptopBattery) {
                return device
            }
        }
    }

    Item {
        id: tankContent
        anchors.fill: parent
        // visible: false

        Rectangle {
            id: tankBackground
            anchors.fill: parent
            color: CatppuccinMocha.surface2
            radius: 3
        } 

        Rectangle {
            id: filledContent
            width: parent.width * batteryPill.getBattery().percentage
            height: parent.height
            anchors.left: parent.left
            color: CatppuccinMocha.green
        }

        Text {
            id: percentText
            visible: false
            color: CatppuccinMocha.crust
            font {
                family: "0xProto Nerd Font"
                bold: true
                pointSize: 9
            }

            anchors.centerIn: parent

            text: `${Math.round(batteryPill.getBattery().percentage * 100)}`
        }

        layer.enabled: true
        layer.effect: OpacityMask {
            maskSource: batteryMask
        } 
    }

    Button {
        anchors.fill: parent
        onClicked: {
            percentText.visible = !percentText.visible
            batteryDetails.visible = !batteryDetails.visible
        }
        background: Rectangle {
            color: "#00000000"
        }
    }

    PopupWindow {
        id: batteryDetails
        color: "transparent"
        visible: false

        implicitWidth: 160
        implicitHeight: 80

        anchor {
            window: toplevelBar
            rect {
                x: parentWindow.width - batteryDetails.width - 20
                y: parentWindow.height
            }
        }

        Rectangle {
            id: batteryDetailsInterior
            // anchors.fill: parent
            radius: 10
            color: CatppuccinMocha.green

            anchors.centerIn: parent

            width: childrenRect.width + 20
            height: childrenRect.height + 20

            Text {
                x: 10
                y: 10

                function formatTime(timeNumber: real): string {
                    if (timeNumber > 3600) {
                        return `${Math.round(timeNumber / 3600)} hours`
                    } else if (timeNumber > 60) {
                        return `${Math.floor(timeNumber / 60)} minutes`
                    } else {
                        return `${timeNumber} seconds`
                    }
                }

                id: timesLeftLabel
                text: `${formatTime(batteryPill.getBattery().timeToEmpty)} left`
                font.family: "0xProto Nerd Font"
            }

            Text {
                id: drainText
                anchors {
                    top: timesLeftLabel.bottom
                    left: timesLeftLabel.left
                }

                property real currentNow
                property real voltageNow

                FileView {
                    id: currentFile
                    path: "/sys/class/power_supply/BAT1/current_now"
                    onLoaded: {
                        drainText.currentNow = parseInt(text())
                    } 
                }

                FileView {
                    id: voltageFile
                    path: "/sys/class/power_supply/BAT1/voltage_now"
                    onLoaded: {
                        drainText.voltageNow = parseInt(text())
                    } 
                }

                Timer {
                    running: true
                    repeat: true
                    interval: 1000
                    onTriggered: {
                        currentFile.reload()
                        voltageFile.reload()
                    }
                }

                // text: `Rate: ${batteryPill.getBattery().changeRate.toFixed(1)} W`
                text: `Rate: ${(( currentNow * voltageNow ) / Math.pow(10, 12)).toFixed(2)} W`
                font.family: "0xProto Nerd Font"
            }
        }
    }
}
