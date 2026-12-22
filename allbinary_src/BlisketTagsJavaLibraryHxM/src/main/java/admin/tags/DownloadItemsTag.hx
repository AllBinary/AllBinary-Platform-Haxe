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
package admin.tags;

//import javax.servlet.jsp.JspTagException;
//import javax.servlet.jsp.tagext.Tag;
import admin.taghelpers.DownloadItemsHelperFactory;
import admin.taghelpers.DownloadItemsRequestHelperFactory;
import org.allbinary.logic.communication.http.request.AbResponseHandler;
import org.allbinary.globals.GLOBALS2;

class DownloadItemsTag extends TableTag {
    public function new() {
        super();
        this.setTagHelperFactory(new DownloadItemsHelperFactory());
        this.setTagRequestHelperFactory(new DownloadItemsRequestHelperFactory());
    }

    // throws JspTagException
    public override function doStartTag() : Int {
        try {
            if (this.isEnabled()) {
                if (this.getCommand() != null) {
                    if (jre.lang.JavaObject.compareTo(this.getCommand(), GLOBALS2.BACKUP) != 0 && jre.lang.JavaObject.compareTo(this.getCommand(), GLOBALS2.RESTORE) != 0 && jre.lang.JavaObject.compareTo(this.getCommand(), this.commonStrings.CREATE) != 0 && jre.lang.JavaObject.compareTo(this.getCommand(), this.commonStrings.DROP) != 0) {
                        var parentTag : Tag = this.getParent();
                        ParentInventoryTagHelper.getInstance().isValid(this, parentTag);
                        this.getPropertiesHashMap().put(AbTagData.PARENT, parentTag);
                    }
                    return super.doStartTag();
                }
            }
            return SKIP_BODY;
        } catch (e : haxe.Exception) {
            AbResponseHandler.sendJspTagRedirect(this.pageContext, e);
            return SKIP_BODY;
        }
    }

}

