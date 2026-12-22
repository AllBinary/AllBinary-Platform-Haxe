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
package org.allbinary.business.context;

import jre.util.HashMap;
//import javax.servlet.jsp.PageContext;
import org.allbinary.logic.communication.http.request.session.WeblisketSession;
import org.allbinary.logic.communication.http.request.session.WeblisketSessionInterface;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

class AbContext {
    public final logUtil : LogUtil = LogUtil.getInstance();
    public final commonStrings : CommonStrings = CommonStrings.getInstance();
    private var propertiesHashMap : HashMap<Dynamic, Dynamic>;
    private var pageContext : PageContext;
    public function new(propertiesHashMap : HashMap<Dynamic, Dynamic>, pageContext : PageContext) {
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
            this.logUtil.putF("Properties HashMap: " + Std.string(propertiesHashMap), this, this.commonStrings.CONSTRUCTOR);
        }
        this.propertiesHashMap = propertiesHashMap;
        this.pageContext = pageContext;
    }

    public function getWeblisketSession() : WeblisketSessionInterface {
        return new WeblisketSession(this.propertiesHashMap, pageContext);
    }

    public function getPageContext() : PageContext {
        return this.pageContext;
    }

    public function getPropertiesHashMap() : HashMap<Dynamic, Dynamic> {
        return this.propertiesHashMap;
    }

}

