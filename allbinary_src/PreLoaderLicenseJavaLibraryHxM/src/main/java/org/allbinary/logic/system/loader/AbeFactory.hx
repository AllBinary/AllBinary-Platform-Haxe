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

import jre.lang.reflect.Constructor;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.java.anyType.ConstructorUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.system.security.AbKeys;
import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface;
import org.allbinary.logic.system.security.licensing.LicensingException;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class AbeFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new AbeFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    public final logUtil : LogUtil = LogUtil.getInstance();
    #if cpp
    private static var jvalue_instance : AbeFactory;
    private static function get_instance() : AbeFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : AbeFactory
    #else
    private static final instance : AbeFactory = new AbeFactory()
    #end
    ;
    public static function getInstance() : AbeFactory {
        return AbeFactory.instance;
    }

    private var useCustomLoader : Bool = false;
    public function new() {
    }

    public function getInstanceFor(...args : Dynamic) : Dynamic {
        if (args.length == 2) {
            return this.getInstanceFor_AbeClientInformationInterface_String(args[0], args[1]);
        }
        if (args.length == 4) {
            return this.getInstanceFor_AbeClientInformationInterface_String_ClassArray_AnyArray(args[0], args[1], args[2], args[3]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: getInstance");
    }

    // throws LicensingException
    // synchronized
    public function getInstanceFor_AbeClientInformationInterface_String(abeClientInformation : AbeClientInformationInterface, className : String) : Any {
        try {
            return this.getClass(abeClientInformation, className).newInstance();
        } catch (e : LicensingException) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().LOADERERROR)) {
                this.logUtil.put("Failure for: " + className, this, "getInstance(classname)", e);
            }
            throw e;
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().LOADERERROR)) {
                this.logUtil.put("Failure for: " + className, this, "getInstance(classname)", e);
            }
            return null;
        }
    }

    // throws LicensingException
    // synchronized
    public function getInstanceFor_AbeClientInformationInterface_String_ClassArray_AnyArray(abeClientInformation : AbeClientInformationInterface, className : String, classes : haxe.ds.Vector<Class<Dynamic>>, params : haxe.ds.Vector<Any>) : Any {
        var constructor : Constructor = null;
        try {
            var parent : ClassLoader = WebappClassLoaderInfo.getLoader();
            if (this.useCustomLoader) {
                var loader : ClassLoader = new AbeClassLoader(parent, AbKeys.getInstance().getKey(abeClientInformation, className));
                var myClass : Class<Dynamic> = loader.loadClass(className);
                constructor = jre.lang.JavaClass.getConstructor(myClass);
                return constructor.newInstance(params);
            } else {
                var myClass : Class<Dynamic> = parent.loadClass(className);
                constructor = jre.lang.JavaClass.getConstructor(myClass);
                return constructor.newInstance(params);
            }
        } catch (e : LicensingException) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().LOADERERROR)) {
                var stringBuffer : StringMaker = new StringMaker();
                stringBuffer.append("Failure for: ");
                stringBuffer.append(className);
                stringBuffer.append(CommonSeps.getInstance().SPACE);
                stringBuffer.append(ConstructorUtil.view(constructor, CommonSeps.getInstance().NEW_LINE));
                this.logUtil.put(Std.string(stringBuffer), this, "getInstance(className,params)", e);
            }
            throw e;
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().LOADERERROR)) {
                var stringBuffer : StringMaker = new StringMaker();
                stringBuffer.append("Failure for: ");
                stringBuffer.append(className);
                stringBuffer.append(CommonSeps.getInstance().SPACE);
                stringBuffer.append(ConstructorUtil.view(constructor, CommonSeps.getInstance().NEW_LINE));
                this.logUtil.put(Std.string(stringBuffer), this, "getInstance(className,params)", e);
            }
            return null;
        }
    }

    // throws LicensingException
    // synchronized
    public function getClass(abeClientInformation : AbeClientInformationInterface, className : String) : Class<Dynamic> {
        try {
            var parent : ClassLoader = WebappClassLoaderInfo.getLoader();
            if (this.useCustomLoader) {
                var loader : ClassLoader = new AbeClassLoader(parent, AbKeys.getInstance().getKey(abeClientInformation, className));
                var c : Class<Dynamic> = loader.loadClass(className);
                return c;
            } else {
                var c : Class<Dynamic> = parent.loadClass(className);
                return c;
            }
        } catch (e : LicensingException) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().LOADERERROR)) {
                this.logUtil.put("Failure for: " + className, this, "getClass(className)", e);
            }
            throw e;
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().LOADERERROR)) {
                this.logUtil.put("Failure for: " + className, this, "getClass(className)", e);
            }
            return null;
        }
    }

}

