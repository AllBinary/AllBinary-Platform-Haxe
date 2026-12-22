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
package tags;

//import javax.servlet.jsp.JspTagException;
import admin.taghelpers.TagHelperFactoryInterface;
import org.allbinary.logic.communication.http.request.AbResponseHandler;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.system.security.licensing.LicensingException;
import taghelpers.ViewHelperFactory;
import tags.transform.info.TransformInfoTag;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

class TransformTag extends TransformInfoTag {
    public var logUtil_TransformTag : LogUtil;
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(TransformTag);
        if (args.length == 0) {
            super(new ViewHelperFactory());
        this.logUtil_TransformTag = LogUtil.getInstance();
            this._newTransformTag0();
        }
        else if (args.length == 1) {
            final tagHelperFactoryInterface : TagHelperFactoryInterface = args[0];
            super(tagHelperFactoryInterface);
        this.logUtil_TransformTag = LogUtil.getInstance();
            this._newTransformTag1(tagHelperFactoryInterface);
        }
    }

    private function _newTransformTag0() : Void {
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG)) {
            this.logUtil_TransformTag.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        }
    }

    private function _newTransformTag1(tagHelperFactoryInterface : TagHelperFactoryInterface) : Void {
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG)) {
            this.logUtil_TransformTag.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        }
    }

    // throws Exception
    public function view() : String {
        try {
            var result : String = (cast jre.lang.JavaClass.getMethod(std.Type.getClass(this.getHelper()), "view").invoke(this.getHelper(), null) : String);
            return result;
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAGERROR)) {
                this.logUtil_TransformTag.put(this.commonStrings.EXCEPTION, this, "view()", e);
            }
            throw e;
        }
    }

    // throws JspTagException
    public override function doStartTag() : Int {
        try {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG)) {
                this.logUtil_TransformTag.putF("Creating with: \n" + Std.string(this.getPropertiesHashMap()), this, tagStrings.DO_START_TAG);
            }
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG)) {
                var stringBuffer : StringMaker = new StringMaker();
                stringBuffer.append("ViewTag Start For: ");
                stringBuffer.append(this.getName());
                stringBuffer.append("\nViewFile: ");
                stringBuffer.append(this.getObjectFile());
                this.logUtil_TransformTag.putF(Std.string(stringBuffer), this, tagStrings.DO_START_TAG);
            }
            this.setHelper();
            pageContext.getOut().print(this.view());
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG)) {
                this.logUtil_TransformTag.putF("Tag End", this, tagStrings.DO_START_TAG);
            }
            return SKIP_BODY;
        } catch (e : LicensingException) {
            AbResponseHandler.sendJspTagLicensingRedirect(this.pageContext, e);
            return SKIP_BODY;
        } catch (e : haxe.Exception) {
            AbResponseHandler.sendJspTagRedirect(this.pageContext, e);
            return SKIP_BODY;
        }
    }

}

