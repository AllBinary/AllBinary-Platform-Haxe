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
package org.allbinary.logic.io;

import jre.io.FileInputStream;
import jre.io.FileNotFoundException;
import jre.io.IOException;
import jre.io.InputStream;
//import java.nio.channels.FileChannel;

class AbFileInputStream extends InputStream {
    private var fileInputStream : FileInputStream;
    public function new(fileInputStream : FileInputStream) {
        super();
        this.fileInputStream = fileInputStream;
    }

    public override function mark(readlimit : Int) : Void {
        this.fileInputStream.mark(readlimit);
    }

    public override function markSupported() : Bool {
        return this.fileInputStream.markSupported();
    }

    // throws IOException
    // synchronized
    public override function reset() : Void {
        this.fileInputStream.reset();
    }

    // throws IOException
    public override function available() : Int {
        return this.fileInputStream.available();
    }

    // throws IOException
    public override function close() : Void {
        this.fileInputStream.close();
    }

    public function getChannel() : FileChannel {
        return this.fileInputStream.getChannel();
    }

    public override function read(...args : Dynamic) : Dynamic {
        if (args.length == 0) {
            return this.read_();
        }
        if (args.length == 1 && (args[0] == null || jre.lang.JavaObject.isArray(args[0]))) {
            return this.read_byteArray(args[0]);
        }
        if (args.length == 3 && (args[0] == null || jre.lang.JavaObject.isArray(args[0])) && Std.isOfType(args[1], Int) && Std.isOfType(args[2], Int)) {
            return this.read_byteArray_int_int(args[0], args[1], args[2]);
        }
        return super.read(...args);
    }

    // throws IOException
    public override function read_() : Int {
        return this.fileInputStream.read();
    }

    // throws IOException
    public override function read_byteArray(b : haxe.ds.Vector<Int>) : Int {
        return this.fileInputStream.read(b);
    }

    // throws IOException
    public override function read_byteArray_int_int(buffer : haxe.ds.Vector<Int>, offset : Int, count : Int) : Int {
        return this.fileInputStream.read(buffer, offset, count);
    }

    // throws IOException
    public override function skip(n : haxe.Int64) : haxe.Int64 {
        return this.fileInputStream.skip(n);
    }

}

