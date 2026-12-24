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
package admin.taghelpers;

import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.business.user.role.BasicUserRole;
import org.allbinary.business.user.role.UserRole;
import org.allbinary.globals.URLGLOBALS;
import org.allbinary.logic.communication.http.file.upload.HttpFilePermissions;
import org.allbinary.logic.communication.http.request.HttpRequestUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.path.AbPath;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.string.CommonLabels;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class AuthenticationHelperUtil {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new AuthenticationHelperUtil();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    public final logUtil : LogUtil = LogUtil.getInstance();
    #if cpp
    private static var jvalue_instance : AuthenticationHelperUtil;
    private static function get_instance() : AuthenticationHelperUtil { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : AuthenticationHelperUtil
    #else
    private static final instance : AuthenticationHelperUtil = new AuthenticationHelperUtil()
    #end
    ;
    public static function getInstance() : AuthenticationHelperUtil {
        return AuthenticationHelperUtil.instance;
    }

    // throws Exception
    public function isAuthorized(authenticationHelper : AuthenticationHelper, filePath : String) : Bool {
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR)) {
            this.logUtil.putF(jre.lang.JavaField.text(CommonLabels.getInstance().START) + filePath, this, "isAuthorized()");
        }
        var endIndex : Int = HttpRequestUtil.getInstance().getLastSeparatorIndex(filePath);
        var fullPath : AbPath = new AbPath(URLGLOBALS.getWebappPath() + filePath.substring(0, endIndex), StringUtil.getInstance().EMPTY_STRING);
        var downloadFilePermissions : HttpFilePermissions = new HttpFilePermissions(fullPath);
        var userRoles : BasicArrayList = downloadFilePermissions.getUserRoles();
        var userRole : UserRole = authenticationHelper.getRole();
        var basicUserRole : BasicUserRole = userRole.getBasicUserRole();
        if (userRoles.contains(basicUserRole)) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
                this.logUtil.putF("Authorized", this, "isAuthorized()");
            }
            return true;
        } else {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
                this.logUtil.putF("Not Authorized: " + Std.string(basicUserRole), this, "isAuthorized()");
            }
            return false;
        }
    }

    public function new() {
    }
}

