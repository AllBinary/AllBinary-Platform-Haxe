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
package org.allbinary.logic.system.loader;

import jre.io.FileInputStream;
import jre.io.IOException;
import jre.util.Map;
import org.allbinary.logic.StdUtil;
import org.allbinary.logic.communication.log.LogBuffer;
import org.allbinary.logic.communication.log.LogFactory;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.StreamUtil;
import org.allbinary.logic.io.path.AbPathData;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.system.security.AbCryptUtil;
import org.allbinary.globals.URLGLOBALS;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class AbeClassLoader extends ClassLoader {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_classes = StdUtil.getInstance().createHashMap();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    public final logUtil : LogUtil;
    private final abCryptUtil : AbCryptUtil;
    private final LOAD_CLASS : String = "loadClass";
    #if cpp
    private static var jvalue_classes : Map<Dynamic, Dynamic>;
    private static function get_classes() : Map<Dynamic, Dynamic> { ensureJavaStaticFields(); return jvalue_classes; }
    private static function set_classes(v : Map<Dynamic, Dynamic>) : Map<Dynamic, Dynamic> { ensureJavaStaticFields(); return jvalue_classes = v; }
    private static var classes(get, set) : Map<Dynamic, Dynamic>
    #else
    private static var classes : Map<Dynamic, Dynamic> = StdUtil.getInstance().createHashMap()
    #end
    ;
    private final ENCRYPTED_EXTENSION : String;
    private static var PATH : String;
    private var key : String;
    public function new(parent : ClassLoader, key : String) {
        super(parent);
        this.logUtil = LogUtil.getInstance();
        this.abCryptUtil = AbCryptUtil.getInstance();
        this.ENCRYPTED_EXTENSION = jre.lang.JavaField.text(AbPathData.getInstance().EXTENSION_SEP) + "abc";
        this.key = key;
        AbeClassLoader.PATH = URLGLOBALS.getWebappPath() + "WEB-INF/classes/";
    }

    public function findLoadedClass1(name : String) : Class<Dynamic> {
        return (cast AbeClassLoader.classes.get(name) : Class<Dynamic>);
    }

    public override function loadClass(...args : Dynamic) : Dynamic {
        if (args.length == 1) {
            return this.loadClass_String(args[0]);
        }
        if (args.length == 2) {
            return this.loadClass_String_boolean(args[0], args[1]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: loadClass");
    }

    // throws ClassNotFoundException
    // synchronized
    public function loadClass_String(name : String) : Class<Dynamic> {
        return this.loadClass(name, false);
    }

    // throws ClassNotFoundException
    // synchronized
    public function loadClass_String_boolean(name : String, resolve : Bool) : Class<Dynamic> {
        var loadedWith : String = "findLoadedClass1";
        var logBuffer : LogBuffer = new LogBuffer();
        try {
            var myClass : Class<Dynamic> = this.findLoadedClass1(name);
            if (myClass == null) {
                try {
                    loadedWith = "super.loadClass";
                    var normalClass : Class<Dynamic> = super.loadClass(name, resolve);
                    if (normalClass != null) {
                        return normalClass;
                    }
                } catch (e : ClassNotFoundException) {
                    logBuffer.add(LogFactory.getInstance("Failed to Load Class: " + name + "\nwith: " + loadedWith, this, this.LOAD_CLASS, e));
                } catch (e : haxe.Exception) {
                    logBuffer.add(LogFactory.getInstance("Failed to Load Class: " + name + "\nwith: " + loadedWith, this, this.LOAD_CLASS, e));
                } catch (e : NoClassDefFoundError) {
                    logBuffer.add(LogFactory.getInstanceF("NoClassDefFoundError Failed Loaded Class: " + name + "\nwith: " + loadedWith, this, this.LOAD_CLASS));
                }
                var classBytes : haxe.ds.Vector<Int> = this.loadClassBytesFromFile(name);
                if (classBytes == null) {
                    throw new ClassNotFoundException("My Bytes not loaded for: " + name + "\nwith: " + "loadClassBytes");
                }
                myClass = defineClass(name, classBytes, 0, classBytes.length);
                if (myClass == null) {
                    throw new ClassNotFoundException("My Class Not Defineable for: " + name + "\nwith: " + "loadClassBytes");
                }
                AbeClassLoader.classes.put(name, myClass);
            } else {
                logBuffer.add(LogFactory.getInstanceF("Already Loaded: " + name + "\nwith: " + loadedWith, this, this.LOAD_CLASS));
            }
            resolveClass(myClass);
            return myClass;
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().LOADERERROR)) {
                logBuffer.logAll();
                this.logUtil.put("Failure loading: " + name + "\nwith: " + loadedWith, this, this.LOAD_CLASS, e);
            }
            return null;
        }
    }

    private function loadClassBytesFromFile(name : String) : haxe.ds.Vector<Int> {
        var in_ : FileInputStream = null;
        var cname : String = StringUtil.getInstance().EMPTY_STRING;
        try {
            cname = jre.lang.JavaField.text(AbeClassLoader.PATH) + StringTools.replace(name, jre.lang.JavaString.text(".".code), jre.lang.JavaString.text(AbPathData.getInstance().SEPARATORCHAR)) + this.ENCRYPTED_EXTENSION;
            in_ = new FileInputStream(cname);
            final decrypted : haxe.ds.Vector<Int> = this.abCryptUtil.decrypt(in_, this.key);
            return decrypted;
        } catch (e : IOException) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().LOADERERROR)) {
                this.logUtil.put("(Before LogBuffer Output) Failure loading Encrypted: " + name + " File: " + cname, "AbeClassLoader", "loadClassBytes", e);
            }
            StreamUtil.getInstance().close(in_);
        } catch (e : haxe.Exception) {
            final loadedWith : String = "loadClassBytes";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().LOADERERROR)) {
                this.logUtil.put("(Before LogBuffer Output) Failed to Loaded Class: " + name + " File: " + cname + "\nwith: " + loadedWith, this, "loadClassBytes", e);
            }
        } catch (e : NoClassDefFoundError) {
            final loadedWith : String = "loadClassBytes";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().LOADERERROR)) {
                this.logUtil.putF("(Before LogBuffer Output) NoClassDefFoundError Failed Loaded Class: " + name + " File: " + cname + "\nwith: " + loadedWith, this, "loadClassBytes");
            }
        }
        return null;
    }

    // throws ClassNotFoundException
    // synchronized
    public function oldLoadClass(name : String, resolve : Bool) : Class<Dynamic> {
        var loadedWith : String = "findLoadedClass1";
        try {
            var myClass : Class<Dynamic> = this.findLoadedClass1(name);
            if (myClass == null) {
                try {
                    loadedWith = "super.loadClass";
                    var normalClass : Class<Dynamic> = super.loadClass(name, resolve);
                    if (normalClass != null) {
                        return normalClass;
                    }
                } catch (e : ClassNotFoundException) {
                    if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().LOADER)) {
                        this.logUtil.putF("Failed Loaded Class: " + name + " with: " + loadedWith, this, this.LOAD_CLASS);
                    }
                } catch (e : haxe.Exception) {
                    if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().LOADER)) {
                        this.logUtil.putF("Failed Loaded Class: " + name + " with: " + loadedWith, this, this.LOAD_CLASS);
                    }
                } catch (e : NoClassDefFoundError) {
                    if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().LOADER)) {
                        this.logUtil.putF("Failed Loaded Class: " + name + " with: " + loadedWith, this, this.LOAD_CLASS);
                    }
                }
                loadedWith = "loadClassBytes";
                var classBytes : haxe.ds.Vector<Int> = this.loadClassBytesFromFile(name);
                if (classBytes == null) {
                    throw new ClassNotFoundException("Bytes not loaded for: " + name);
                }
                myClass = defineClass(name, classBytes, 0, classBytes.length);
                if (myClass == null) {
                    throw new ClassNotFoundException("Class Not Defineable for: " + name);
                }
                AbeClassLoader.classes.put(name, myClass);
            } else {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().LOADER)) {
                    this.logUtil.putF("Already Loaded: " + name + " with: " + loadedWith, this, this.LOAD_CLASS);
                }
            }
            resolveClass(myClass);
            return myClass;
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().LOADERERROR)) {
                this.logUtil.put("Failure loading: " + name, "AbeClassLoader", this.LOAD_CLASS, e);
            }
            return null;
        }
    }

}

