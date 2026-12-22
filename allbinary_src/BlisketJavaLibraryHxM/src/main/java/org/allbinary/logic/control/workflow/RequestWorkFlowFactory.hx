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
package org.allbinary.logic.control.workflow;

import jre.util.HashMap;
//import javax.servlet.ServletConfig;
//import javax.servlet.ServletContext;
//import javax.servlet.ServletRequest;
//import javax.servlet.ServletResponse;
//import javax.servlet.http.HttpServletRequest;
//import javax.servlet.jsp.PageContext;
import org.allbinary.data.tables.workflow.WorkFlowEntityFactory;
import org.allbinary.logic.communication.http.request.session.WeblisketSession;
import org.allbinary.logic.io.path.AbPathData;
import org.allbinary.logic.system.security.licensing.LicensingException;

class RequestWorkFlowFactory {
    public function new() {
    }

    public static function getInstance(...args : Dynamic) : Dynamic {
        if (args.length == 4) {
            return RequestWorkFlowFactory.getInstance_ServletRequest_ServletResponse_ServletConfig_ServletContext(args[0], args[1], args[2], args[3]);
        }
        if (args.length == 2) {
            return RequestWorkFlowFactory.getInstance_HashMap_PageContext(args[0], args[1]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: getInstance");
    }

    // throws Exception, LicensingException
    public static function getInstance_ServletRequest_ServletResponse_ServletConfig_ServletContext(request : ServletRequest, response : ServletResponse, servletConfig : ServletConfig, servletContext : ServletContext) : WorkFlowInterface {
        var httpRequest : HttpServletRequest = (cast request : HttpServletRequest);
        var requestCommand : String = httpRequest.getPathInfo();
        var index : Int = requestCommand.indexOf(jre.lang.JavaString.text(AbPathData.getInstance().SEPARATOR));
        var storeName : String = requestCommand.substring(0, index);
        var requestName : String = requestCommand.substring(index, requestCommand.length);
        return WorkFlowEntityFactory.getInstance().create2().get(requestName, storeName);
    }

    // throws Exception, LicensingException
    public static function getInstance_HashMap_PageContext(hashMap : HashMap<Dynamic, Dynamic>, pageContext : PageContext) : WorkFlowInterface {
        var workFlowName : String = (cast pageContext.getRequest().getParameter(WorkFlowData.getInstance().NAME) : String);
        var weblisketSession : WeblisketSession = new WeblisketSession(hashMap, pageContext);
        var storeName : String = weblisketSession.getStoreName();
        return WorkFlowEntityFactory.getInstance().create2().get(workFlowName, storeName);
    }

}

