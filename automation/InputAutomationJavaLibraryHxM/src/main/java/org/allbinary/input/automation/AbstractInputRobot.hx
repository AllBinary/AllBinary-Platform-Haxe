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
package org.allbinary.input.automation;

//import java.awt.Point;
//import java.awt.Rectangle;
//import javax.help.HelpSet;
import org.allbinary.logic.communication.log.LogUtil;

class AbstractInputRobot {
    public final logUtil : LogUtil = LogUtil.getInstance();
    private var helpSet : HelpSet = null;
    public function new(helpSet : HelpSet) {
        this.setHelpSet(helpSet);
    }

    public function getHelpSet() : HelpSet {
        return this.helpSet;
    }

    public function mouseMove(...args : Dynamic) : Dynamic {
        if (args.length == 1) {
            this.mouseMove_Point(args[0]);
            return null;
        }
        if (args.length == 2) {
            this.mouseMove_Integer_Integer(args[0], args[1]);
            return null;
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: mouseMove");
    }

    public function mouseMove_Point(point : Point) : Void {
        this.mouseMove(point.x, point.y);
        this.logUtil.putF("Moved Mouse To: x: " + jre.lang.JavaField.text(point.x) + " y: " + jre.lang.JavaField.text(point.y), this, "moveMouse");
    }

    public function mouseMoveToTarget(...args : Dynamic) : Dynamic {
        if (args.length == 3) {
            this.mouseMoveToTarget_Rectangle_Integer_Integer(args[0], args[1], args[2]);
            return null;
        }
        if (args.length == 1) {
            this.mouseMoveToTarget_Rectangle(args[0]);
            return null;
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: mouseMoveToTarget");
    }

    // throws Exception
    public function mouseMoveToTarget_Rectangle_Integer_Integer(rectangle : Rectangle, x : Null<Int>, y : Null<Int>) : Void {
        var point : Point = PointHelper.getCenterPoint(rectangle);
        this.mouseMove(point.x + x, point.y + y);
        this.logUtil.putF("Moved Mouse To: x: " + jre.lang.JavaField.text(point.x) + " y: " + jre.lang.JavaField.text(point.y) + " in the middle of: " + rectangle, this, "moveMouseToTarget");
    }

    // throws Exception
    public function mouseMoveToTarget_Rectangle(rectangle : Rectangle) : Void {
        this.mouseMoveToTarget(rectangle, 0, 0);
    }

    public function mouseMove_Integer_Integer(x : Null<Int>, y : Null<Int>) : Void {
        throw new jre.lang.JavaException();
    }

    private function setHelpSet(helpSet : HelpSet) : Void {
        this.helpSet = helpSet;
    }

}

