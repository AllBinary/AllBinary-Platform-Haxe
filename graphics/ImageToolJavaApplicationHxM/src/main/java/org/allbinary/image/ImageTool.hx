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
package org.allbinary.image;

import org.allbinary.thread.ARunnable;
import org.allbinary.image.gui.ImageToolJFrame;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import jre.awt.EventQueue;

@:allow(org.allbinary.image) class ImageTool {
    public final logUtil : LogUtil = LogUtil.getInstance();
    public function new() {
    }

    public static function main(args : haxe.ds.Vector<String>) : Void {
        EventQueue.invokeLater(new ImageTool_Anon_main_1());
    }

}

