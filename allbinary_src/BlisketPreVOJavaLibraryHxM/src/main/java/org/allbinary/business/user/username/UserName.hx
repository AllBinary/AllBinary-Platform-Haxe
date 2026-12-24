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
package org.allbinary.business.user.username;

import jre.util.HashMap;
import org.allbinary.business.user.UserData;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.java.bool.BooleanFactory;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringValidationUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class UserName {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new UserName();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    public var logUtil : LogUtil = LogUtil.getInstance();
    #if cpp
    private static var jvalue_instance : UserName;
    private static function get_instance() : UserName { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : UserName
    #else
    private static final instance : UserName = new UserName()
    #end
    ;
    public static function getInstance() : UserName {
        return UserName.instance;
    }

    private var userName : String;
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(UserName);
        if (args.length == 0) {
            this._newUserName0();
        }
        else if (args.length == 1) {
            final hashMap : HashMap<Dynamic, Dynamic> = args[0];
            this._newUserName1(hashMap);
        }
    }

    private function _newUserName0() : Void {
    }

    private function _newUserName1(hashMap : HashMap<Dynamic, Dynamic>) : Void {
        this.userName = (cast hashMap.get(UserData.USERNAME) : String);
    }

    public function isValid(...args : Dynamic) : Dynamic {
        if (args.length == 0) {
            return this.isValid_();
        }
        if (args.length == 1) {
            return this.isValid_String(args[0]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: isValid");
    }

    public function isValid_() : Null<Bool> {
        try {
            return this.isValid_String(this.userName);
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)) {
                this.logUtil.put("Failed to validate form", this, "isUserNameValid()", e);
            }
            return false;
        }
    }

    public function get() : String {
        return this.userName;
    }

    public function isValid_String(aUserName : String) : Null<Bool> {
        final commonStrings : CommonStrings = CommonStrings.getInstance();
        try {
            final booleanFactory : BooleanFactory = BooleanFactory.getInstance();
            var valid : Null<Bool> = booleanFactory.TRUE;
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VALIDATION)) {
                this.logUtil.putF("UserName: " + aUserName, this, commonStrings.IS_VALID);
            }
            if (!StringValidationUtil.getInstance().isValidRequired(aUserName, 5, UserData.MAXLEN)) {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VALIDATION)) {
                    this.logUtil.putF("UserName is invalid", this, commonStrings.IS_VALID);
                }
                valid = booleanFactory.FALSE;
            }
            return valid;
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)) {
                this.logUtil.put("Failed to validate form", this, commonStrings.IS_VALID, e);
            }
            return false;
        }
    }

    public static function getValidationInfo(aUserName : String) : String {
        if (!StringValidationUtil.getInstance().isValidRequired(aUserName, 5, UserData.MAXLEN)) {
            return "Please enter a User Name with more than 5 characters.<br/>";
        }
        return StringUtil.getInstance().EMPTY_STRING;
    }

}

