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
package org.allbinary.collision;

//import java.awt.Rectangle;
import org.allbinary.graphics.GPoint;

class RectangleCollisionUtil {
    public function new() {
    }

    public static function isCollision(...args : Dynamic) : Dynamic {
        if (args.length == 2 && (args[0] == null || Std.isOfType(args[0], Rectangle)) && (args[1] == null || Std.isOfType(args[1], GPoint))) {
            return RectangleCollisionUtil.isCollision_Rectangle_GPoint(args[0], args[1]);
        }
        if (args.length == 2) {
            return RectangleCollisionUtil.isCollision_Rectangle_Rectangle(args[0], args[1]);
        }
        if (args.length == 8) {
            return RectangleCollisionUtil.isCollision_int_int_int_int_int_int_int_int(args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: isCollision");
    }

    public static function isCollision_Rectangle_GPoint(rectangle : Rectangle, point : GPoint) : Bool {
        if (point.getX() > (jre.lang.JavaNumber.toInt(rectangle.x) + rectangle.getWidth()) || point.getY() > (jre.lang.JavaNumber.toInt(rectangle.y) + rectangle.getHeight()) || point.getX() < rectangle.x || point.getY() < rectangle.y) {
            return false;
        } else {
            return true;
        }
    }

    public static function isCollision_Rectangle_Rectangle(rectangle1 : Rectangle, rectangle2 : Rectangle) : Bool {
        return RectangleCollisionUtil.isCollision(rectangle1.x, rectangle1.y, rectangle1.x + rectangle1.width, rectangle1.y + rectangle1.height, rectangle2.x, rectangle2.y, rectangle2.x + rectangle2.width, rectangle2.y + rectangle2.height);
    }

    private static function isCollision_int_int_int_int_int_int_int_int(rectX1 : Int, rectY1 : Int, rectX2 : Int, rectY2 : Int, rect2X1 : Int, rect2Y1 : Int, rect2X2 : Int, rect2Y2 : Int) : Bool {
        if (rect2X1 >= rectX2 || rect2Y1 >= rectY2 || rect2X2 <= rectX1 || rect2Y2 <= rectY1) {
            return false;
        } else {
            return true;
        }
    }

}

