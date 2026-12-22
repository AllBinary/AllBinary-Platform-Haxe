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
package views.admin.user;

import jre.util.HashMap;
//import javax.servlet.http.HttpServletRequest;
import org.allbinary.business.user.username.UserName;
import org.allbinary.data.tables.user.UserEntityFactory;
import org.allbinary.logic.communication.http.request.RequestParams;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.control.validate.ValidationComponentInterface;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.visual.transform.info.TransformInfoInterface;
import org.w3c.dom.Document;
import org.w3c.dom.Node;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

class EditValidationUserView extends UserView implements ValidationComponentInterface {
    public final logUtil_EditValidationUserView : LogUtil;
    private var userName : String;
    public function new(transformInfoInterface : TransformInfoInterface) {
        super(transformInfoInterface);
        this.logUtil_EditValidationUserView = LogUtil.getInstance();
        var httpServletRequest : HttpServletRequest = (cast this.getPageContext().getRequest() : HttpServletRequest);
        var hashMap : HashMap<Dynamic, Dynamic> = new RequestParams(httpServletRequest).toHashMap();
        this.userName = new UserName(hashMap).get();
    }

    public function isValid(...args : Dynamic) : Dynamic {
        if (args.length == 0) {
            return this.isValid_();
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: isValid");
    }

    public function isValid_() : Null<Bool> {
        try {
            if (UserName.getInstance().isValid(this.userName) == true) {
                this.user = UserEntityFactory.getInstance().getUser(this.userName);
                if (this.user == null) {
                    return false;
                }
            } else {
                return false;
            }
            return this.user.isValid();
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR)) {
                this.logUtil_EditValidationUserView.put("Failed to validate form", this, this.commonStrings.IS_VALID, e);
            }
            return false;
        }
    }

    public function validationInfo(...args : Dynamic) : Dynamic {
        if (args.length == 0) {
            return this.validationInfo_();
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: validationInfo");
    }

    public function validationInfo_() : String {
        try {
            var stringBuffer : StringMaker = new StringMaker();
            if (UserName.getInstance().isValid(this.userName) == true) {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
                    this.logUtil_EditValidationUserView.putF("User Name is valid", this, "validationInfo()");
                }
                this.user = UserEntityFactory.getInstance().getUser(this.userName);
                if (this.user == null) {
                    stringBuffer.append("User does not exist.<br />");
                    return Std.string(stringBuffer);
                }
            } else {
                stringBuffer.append("User Name is not valid.<br />");
                return Std.string(stringBuffer);
            }
            if (this.user.isValid() == false) {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
                    this.logUtil_EditValidationUserView.putF("User exists but is invalid - Probably manually modified", this, "validationInfo()");
                }
                stringBuffer.append("User data is not valid - Please call administrator.<br />");
                stringBuffer.append(this.user.validationInfo());
            }
            return Std.string(stringBuffer);
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR)) {
                this.logUtil_EditValidationUserView.put("Failed to generate validation error info", this, "validationInfo()", e);
            }
            return "Error Validating Form";
        }
    }

    public function toValidationInfoDoc() : Document {
        return null;
    }

    public function toValidationInfoNode(document : Document) : Node {
        return null;
    }

    // throws Exception
    public override function getTransformInfoInterface() : TransformInfoInterface {
        return super.getTransformInfoInterface();
    }

}

