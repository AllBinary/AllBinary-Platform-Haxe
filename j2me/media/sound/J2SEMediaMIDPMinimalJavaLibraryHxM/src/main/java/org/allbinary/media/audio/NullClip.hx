/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
package org.allbinary.media.audio;

import jre.io.IOException;
import javax.sound.sampled.AudioFormat;
import javax.sound.sampled.AudioInputStream;
import javax.sound.sampled.BooleanControl;
import javax.sound.sampled.Clip;
import javax.sound.sampled.Control;
import javax.sound.sampled.Control.Type;
import javax.sound.sampled.DataLine.Info;
import javax.sound.sampled.LineListener;
import javax.sound.sampled.LineUnavailableException;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class NullClip implements Clip {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NULL_CONTROL = new NullJ2SEControl(BooleanControl.Type.MUTE);
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_NULL_CONTROL : NullJ2SEControl;
    private static function get_NULL_CONTROL() : NullJ2SEControl { ensureJavaStaticFields(); return jvalue_NULL_CONTROL; }
    public static var NULL_CONTROL(get, never) : NullJ2SEControl
    #else
    public static final NULL_CONTROL : NullJ2SEControl = new NullJ2SEControl(BooleanControl.Type.MUTE)
    #end
    ;
    public function open(...args : Dynamic) : Dynamic {
        if (args.length == 4) {
            this.open_AudioFormat_byteArray_int_int(args[0], args[1], args[2], args[3]);
            return null;
        }
        if (args.length == 1) {
            this.open_AudioInputStream(args[0]);
            return null;
        }
        if (args.length == 0) {
            this.open_();
            return null;
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: open");
    }

    // throws LineUnavailableException
    public function open_AudioFormat_byteArray_int_int(format : AudioFormat, data : haxe.ds.Vector<Int>, offset : Int, bufferSize : Int) : Void {
    }

    // throws LineUnavailableException, IOException
    public function open_AudioInputStream(stream : AudioInputStream) : Void {
    }

    public function getFrameLength() : Int {
        return 0;
    }

    public function getMicrosecondLength() : haxe.Int64 {
        return 0;
    }

    public function setFramePosition(frames : Int) : Void {
    }

    public function setMicrosecondPosition(microseconds : haxe.Int64) : Void {
    }

    public function setLoopPoints(start : Int, end : Int) : Void {
    }

    public function loop(count : Int) : Void {
    }

    public function drain() : Void {
    }

    public function flush() : Void {
    }

    public function start() : Void {
    }

    public function stop() : Void {
    }

    public function isRunning() : Bool {
        return false;
    }

    public function isActive() : Bool {
        return false;
    }

    public function getFormat() : AudioFormat {
        return NullAudioFormat.NULL_AUDIO_FORMAT;
    }

    public function getBufferSize() : Int {
        return 0;
    }

    public function available() : Int {
        return 0;
    }

    public function getFramePosition() : Int {
        return 0;
    }

    public function getLongFramePosition() : haxe.Int64 {
        return haxe.Int64.ofInt(0);
    }

    public function getMicrosecondPosition() : haxe.Int64 {
        return haxe.Int64.ofInt(0);
    }

    public function getLevel() : Float {
        return 0.0;
    }

    public function getLineInfo() : Info {
        return new Info(std.Type.getClass(this), NullAudioFormat.NULL_AUDIO_FORMAT);
    }

    // throws LineUnavailableException
    public function open_() : Void {
    }

    public function close() : Void {
    }

    public function isOpen() : Bool {
        return false;
    }

    public function getControls() : haxe.ds.Vector<Control> {
        return haxe.ds.Vector.fromArrayCopy([for (index in 0...0) null]);
    }

    public function isControlSupported(control : Type) : Bool {
        return false;
    }

    public function getControl(control : Type) : Control {
        return NullClip.NULL_CONTROL;
    }

    public function addLineListener(listener : LineListener) : Void {
    }

    public function removeLineListener(listener : LineListener) : Void {
    }

    public function new() {
    }
}

