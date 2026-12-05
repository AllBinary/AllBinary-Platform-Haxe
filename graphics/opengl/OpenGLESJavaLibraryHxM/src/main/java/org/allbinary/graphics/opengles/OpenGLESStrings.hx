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
package org.allbinary.graphics.opengles;

import javax.microedition.khronos.opengles.GL10;
import javax.microedition.lcdui.Font;
import javax.microedition.lcdui.Graphics;

class OpenGLESStrings {
    // throws Exception
    public function set(gl : GL10) : Void {
        throw new jre.lang.JavaException();
    }

    public function initFont(gl : GL10, width : Int, height : Int) : Void {
        throw new jre.lang.JavaException();
    }

    // throws Exception
    public function update(gl : GL10, width : Int, height : Int) : Void {
        throw new jre.lang.JavaException();
    }

    public function drawChar(gl : GL10, graphics : Graphics, character : Int, x : Int, y : Int, anchor : Int) : Void {
        throw new jre.lang.JavaException();
    }

    public function drawChars(gl : GL10, graphics : Graphics, data : haxe.ds.Vector<Int>, offset : Int, length : Int, x : Int, y : Int, anchor : Int) : Void {
        throw new jre.lang.JavaException();
    }

    public function drawString(gl : GL10, graphics : Graphics, string : String, x : Int, y : Int, anchor : Int) : Void {
        throw new jre.lang.JavaException();
    }

    public function drawSubstring(gl : GL10, graphics : Graphics, string : String, offset : Int, len : Int, x : Int, y : Int, anchor : Int) : Void {
        throw new jre.lang.JavaException();
    }

    public function charWidth(ch : Int) : Int {
        throw new jre.lang.JavaException();
    }

    public function charsWidth(ch : haxe.ds.Vector<Int>, offset : Int, length : Int) : Int {
        throw new jre.lang.JavaException();
    }

    public function stringWidth(...args : Dynamic) : Dynamic {
        if (args.length == 1) {
            return this.stringWidth_String(args[0]);
        }
        if (args.length == 3) {
            return this.stringWidth_String_int_int(args[0], args[1], args[2]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: stringWidth");
    }

    public function stringWidth_String(string : String) : Int {
        throw new jre.lang.JavaException();
    }

    public function stringWidth_String_int_int(string : String, offset : Int, len : Int) : Int {
        throw new jre.lang.JavaException();
    }

    public function new() {
    }
}

