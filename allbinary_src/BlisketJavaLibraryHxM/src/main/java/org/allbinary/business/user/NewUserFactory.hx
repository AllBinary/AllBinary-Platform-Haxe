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
package org.allbinary.business.user;

import jre.util.HashMap;
//import javax.servlet.http.HttpServletRequest;
import org.allbinary.business.user.modules.User;
import org.allbinary.business.user.role.UserRoleData;
import org.allbinary.logic.communication.http.request.RequestParams;
import org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface;
import org.allbinary.logic.visual.transform.info.TransformInfoInterface;

class NewUserFactory {
    public function new() {
    }

    public static function getInstance(...args : Dynamic) : Dynamic {
        if (args.length == 0) {
            return NewUserFactory.getInstance_();
        }
        if (args.length == 1) {
            return NewUserFactory.getInstance_TransformInfoInterface(args[0]);
        }
        if (args.length == 2) {
            return NewUserFactory.getInstance_HttpServletRequest_HashMap(args[0], args[1]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: getInstance");
    }

    // throws Exception
    public static function getInstance_() : UserInterface {
        return new User();
    }

    // throws Exception
    public static function getInstance_TransformInfoInterface(transformInfoInterface : TransformInfoInterface) : UserInterface {
        var httpTransformInfoInterface : TransformInfoHttpInterface = (cast transformInfoInterface : TransformInfoHttpInterface);
        var httpServletRequest : HttpServletRequest = (cast httpTransformInfoInterface.getPageContext().getRequest() : HttpServletRequest);
        var hashMap : HashMap<Dynamic, Dynamic> = new RequestParams(httpServletRequest).toHashMap();
        var role : String = (cast httpTransformInfoInterface.getPropertiesHashMap().get(Std.string(UserRoleData.NAME)) : String);
        hashMap.put(Std.string(UserRoleData.NAME), role);
        return CreateUserFactory.getInstance(hashMap);
    }

    // throws Exception
    public static function getInstance_HttpServletRequest_HashMap(httpServletRequest : HttpServletRequest, propertiesHashMap : HashMap<Dynamic, Dynamic>) : UserInterface {
        if (propertiesHashMap != null) {
            var requestHashMap : HashMap<Dynamic, Dynamic> = new RequestParams(httpServletRequest).toHashMap();
            var roleString : String = (cast propertiesHashMap.get(Std.string(UserRoleData.NAME)) : String);
            requestHashMap.put(Std.string(UserRoleData.NAME), roleString);
            return CreateUserFactory.getInstance(requestHashMap);
        } else {
            throw new jre.lang.JavaException("Null HashMap");
        }
    }

}

