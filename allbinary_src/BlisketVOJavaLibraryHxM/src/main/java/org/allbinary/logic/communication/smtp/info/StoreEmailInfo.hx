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
package org.allbinary.logic.communication.smtp.info;

import org.allbinary.business.context.configuration.ContextConfigurationInterface;
import org.allbinary.business.context.modules.storefront.StoreFrontInterface;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfigurationInterface;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

class StoreEmailInfo extends BasicEmailInfo {
    public final logUtil_StoreEmailInfo : LogUtil;
    private var storeFrontInterface : StoreFrontInterface;
    public function new(storeFrontInterface : StoreFrontInterface, subject : String, textBody : String) {
        super(subject, textBody);
        this.logUtil_StoreEmailInfo = LogUtil.getInstance();
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGING)) {
            final commonStrings : CommonStrings = CommonStrings.getInstance();
            this.logUtil_StoreEmailInfo.putF(commonStrings.START, this, commonStrings.CONSTRUCTOR);
        }
        this.storeFrontInterface = storeFrontInterface;
        this.init();
    }

    // throws Exception
    public override function init() : Void {
        var contextConfigurationInterface : ContextConfigurationInterface = this.storeFrontInterface.getContextConfigurationInterface();
        var emailServerConfigurationInterface : EmailServerConfigurationInterface = contextConfigurationInterface.getEmailServerConfigurationInterface();
        this.setEmailServerConfigurationInterface(emailServerConfigurationInterface);
    }

}

