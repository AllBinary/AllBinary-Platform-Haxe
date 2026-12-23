/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
package org.allbinary.input.automation.robot;

//import java.awt.Point;
//import java.awt.Rectangle;
//import java.awt.Color;
//import java.awt.image.BufferedImage;
//import javax.help.HelpSet;
import org.allbinary.input.automation.AbstractInputRobot;
import org.allbinary.input.automation.PointFactory;
import org.allbinary.logic.communication.log.LogUtil;

class NullInputRobot extends AbstractInputRobot implements InputRobotInterface {
    public final logUtil_NullInputRobot : LogUtil;
    public static final LIBRARY_NAME : String = "null";
    public static final NAME : String = "NULL";
    public function new() {
        super(null);
        this.logUtil_NullInputRobot = LogUtil.getInstance();
    }

    public function getName() : String {
        return NullInputRobot.NAME;
    }

    public override function getHelpSet() : HelpSet {
        return null;
    }

    public function getMousePoint() : Point {
        return PointFactory.getInstance(0, 0);
    }

    public function keyPress(keycode : Null<Int>) : Void {
        this.logUtil_NullInputRobot.putF("KeyCode: " + keycode, this, "keyPress");
    }

    public function keyRelease(keycode : Null<Int>) : Void {
        this.logUtil_NullInputRobot.putF("KeyCode: " + keycode, this, "keyRelease");
    }

    public override function mouseMove(...args : Dynamic) : Dynamic {
        if (args.length == 2 && (args[0] == null || Std.isOfType(args[0], Int)) && (args[1] == null || Std.isOfType(args[1], Int))) {
            this.mouseMove_Integer_Integer(args[0], args[1]);
            return null;
        }
        if (args.length == 1 && (args[0] == null || Std.isOfType(args[0], Point))) {
            this.mouseMove_Point(args[0]);
            return null;
        }
        return super.mouseMove(...args);
    }

    public override function mouseMove_Integer_Integer(x : Null<Int>, y : Null<Int>) : Void {
        this.logUtil_NullInputRobot.putF("X: " + x + " Y: " + y, this, "mouseMove");
    }

    public function mousePress(buttons : Null<Int>) : Void {
        this.logUtil_NullInputRobot.putF("Buttons: " + buttons, this, "mousePress");
    }

    public function mouseRelease(buttons : Null<Int>) : Void {
        this.logUtil_NullInputRobot.putF("Buttons: " + buttons, this, "mouseRelease");
    }

    public function createScreenCapture(screenRect : Rectangle) : BufferedImage {
        return null;
    }

    public function delay(ms : Null<Int>) : Void {
    }

    public function getAutoDelay() : Null<Int> {
        return -1;
    }

    public function getPixelColor(x : Null<Int>, y : Null<Int>) : Color {
        return null;
    }

    public function isAutoWaitForIdle() : Bool {
        return false;
    }

    public function mouseWheel(wheelAmt : Null<Int>) : Void {
    }

    public function setAutoDelay(ms : Null<Int>) : Void {
    }

    public function setAutoWaitForIdle(isOn : Bool) : Void {
    }

    public function toString() : String {
        return "DirectXWindowsInputRobot";
    }

    public function waitForIdle() : Void {
    }

    public override function mouseMove_Point(point : Point) : Void {
        super.mouseMove_Point(point);
    }

    public override function mouseMoveToTarget(...args : Dynamic) : Dynamic {
        if (args.length == 1 && (args[0] == null || Std.isOfType(args[0], Rectangle))) {
            this.mouseMoveToTarget_Rectangle(args[0]);
            return null;
        }
        if (args.length == 3 && (args[0] == null || Std.isOfType(args[0], Rectangle)) && (args[1] == null || Std.isOfType(args[1], Int)) && (args[2] == null || Std.isOfType(args[2], Int))) {
            this.mouseMoveToTarget_Rectangle_Integer_Integer(args[0], args[1], args[2]);
            return null;
        }
        return super.mouseMoveToTarget(...args);
    }

    // throws Exception
    public override function mouseMoveToTarget_Rectangle(rectangle : Rectangle) : Void {
        super.mouseMoveToTarget_Rectangle(rectangle);
    }

    // throws Exception
    public override function mouseMoveToTarget_Rectangle_Integer_Integer(rectangle : Rectangle, x : Null<Int>, y : Null<Int>) : Void {
        super.mouseMoveToTarget_Rectangle_Integer_Integer(rectangle, x, y);
    }

}

