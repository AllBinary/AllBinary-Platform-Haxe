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

import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

class EmailInfo {
    public var logUtil : LogUtil = LogUtil.getInstance();
    private var basicEmailInfo : BasicEmailInfo = null;
    private var htmlAttachment : String = null;
    private var contentBase : String = null;
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(EmailInfo);
        if (args.length == 1) {
            final basicEmailInfo : BasicEmailInfo = args[0];
            this._newEmailInfo0(basicEmailInfo);
        }
        else if (args.length == 3) {
            final basicEmailInfo : BasicEmailInfo = args[0];
            final htmlAttachment : String = args[1];
            final contentBase : String = args[2];
            this._newEmailInfo1(basicEmailInfo, htmlAttachment, contentBase);
        }
    }

    private function _newEmailInfo0(basicEmailInfo : BasicEmailInfo) : Void {
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGING)) {
            final commonStrings : CommonStrings = CommonStrings.getInstance();
            this.logUtil.putF(commonStrings.START, this, commonStrings.CONSTRUCTOR);
        }
        this.init(basicEmailInfo, null, null);
    }

    private function _newEmailInfo1(basicEmailInfo : BasicEmailInfo, htmlAttachment : String, contentBase : String) : Void {
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGING)) {
            final commonStrings : CommonStrings = CommonStrings.getInstance();
            this.logUtil.putF(commonStrings.START, this, commonStrings.CONSTRUCTOR);
        }
        this.init(basicEmailInfo, null, null);
    }

    private function init(basicEmailInfo : BasicEmailInfo, htmlAttachment : String, contentBase : String) : Void {
        this.basicEmailInfo = basicEmailInfo;
        this.htmlAttachment = htmlAttachment;
        this.contentBase = contentBase;
    }

    public function getBasicEmailInfo() : BasicEmailInfo {
        return this.basicEmailInfo;
    }

    public function getHtmlAttachment() : String {
        return this.htmlAttachment;
    }

    public function getContentBase() : String {
        return this.contentBase;
    }

    public function toString() : String {
        return "Email Info: \n " + Std.string(this.getBasicEmailInfo());
    }

}

