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

//import java.awt.Rectangle;
//import java.awt.Color;
//import java.awt.Point;
//import java.awt.image.BufferedImage;
//import javax.help.HelpSet;

interface InputRobotInterface {
    function getName() : String;

    function getHelpSet() : HelpSet;

    function createScreenCapture(screenRect : Rectangle) : BufferedImage;

    function delay(ms : Null<Int>) : Void;

    function getAutoDelay() : Null<Int>;

    function getPixelColor(x : Null<Int>, y : Null<Int>) : Color;

    function isAutoWaitForIdle() : Bool;

    function keyPress(keycode : Null<Int>) : Void;

    function keyRelease(keycode : Null<Int>) : Void;

    function getMousePoint() : Point;

    function mouseMove(...args : Dynamic) : Dynamic;

    function mouseMove_Integer_Integer(x : Null<Int>, y : Null<Int>) : Void;

    function mousePress(buttons : Null<Int>) : Void;

    function mouseRelease(buttons : Null<Int>) : Void;

    function mouseWheel(wheelAmt : Null<Int>) : Void;

    function setAutoDelay(ms : Null<Int>) : Void;

    function setAutoWaitForIdle(isOn : Bool) : Void;

    function toString() : String;

    function waitForIdle() : Void;

    function mouseMove_Point(point : Point) : Void;

    function mouseMoveToTarget(...args : Dynamic) : Dynamic;

    // throws Exception
    function mouseMoveToTarget_Rectangle(rectangle : Rectangle) : Void;

    // throws Exception
    function mouseMoveToTarget_Rectangle_Integer_Integer(rectangle : Rectangle, x : Null<Int>, y : Null<Int>) : Void;

}

