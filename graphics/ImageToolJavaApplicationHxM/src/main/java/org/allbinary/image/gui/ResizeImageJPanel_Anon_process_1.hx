/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
package org.allbinary.image.gui;

//import java.awt.image.BufferedImage;
//import java.awt.image.Raster;
import jre.io.File;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileWrapperUtil;
import org.allbinary.media.image.ImagePersistanceUtil;
import org.allbinary.media.image.ImageProcessorInput;
import org.allbinary.media.image.ImageProcessorInputCompositeInterface;
import org.allbinary.media.image.ImageUtil;
import org.allbinary.string.CommonStrings;
import jre.awt.Dimension;
//import java.awt.event.ActionEvent;
//import java.awt.event.ActionListener;
//import javax.swing.DefaultComboBoxModel;
//import javax.swing.GroupLayout;
//import javax.swing.JButton;
//import javax.swing.JComboBox;
//import javax.swing.JLabel;
//import javax.swing.JPanel;
//import javax.swing.JTextField;
//import javax.swing.LayoutStyle;

@:allow(org.allbinary.image.gui) class ResizeImageJPanel_Anon_process_1 extends Thread {
    public var jouter : ResizeImageJPanel;
    public function new(jouter : ResizeImageJPanel) {
        super();
        this.jouter = jouter;
    }

    public override function run() : Void {
        final logUtil : LogUtil = LogUtil.getInstance();
        try {
            final imageUtil : ImageUtil = ImageUtil.getInstance();
            final percent : Null<Int> = Std.parseInt((cast jouter.jComboBox1.getSelectedItem() : String));
            final percentAsFloat : Null<Float> = Std.parseFloat(jouter.floatPercentJTextField.getText());
            final imageProcessorInput : ImageProcessorInput = jouter.getImageProcessorInput();
            final files : haxe.ds.Vector<File> = imageProcessorInput.getFiles();
            var generatedBufferedImageArray : haxe.ds.Vector<BufferedImage> = null;
            if (jre.lang.JavaNumber.toInt(percentAsFloat) != -1) {
                generatedBufferedImageArray = imageUtil.createBufferedImage2(imageProcessorInput.getBufferedImageArray(), percentAsFloat, true);
            } else if (jre.lang.JavaNumber.toInt(percent) != -1) {
                generatedBufferedImageArray = imageUtil.createBufferedImageForResize(imageProcessorInput.getBufferedImageArray(), percent, true);
            } else {
                final width : Null<Int> = Std.parseInt((cast jouter.jTextField1.getText() : String));
                final height : Null<Int> = Std.parseInt((cast jouter.jTextField2.getText() : String));
                generatedBufferedImageArray = imageUtil.createBufferedImage3(imageProcessorInput.getBufferedImageArray(), width, height, true);
            }
            final araster : Raster = generatedBufferedImageArray[0].getAlphaRaster();
            if (araster == null) {
                trace("No Alpha Channel In Result");
            } else {
                trace("Found Alpha Channel In Result");
            }
            final imagePersistanceUtil : ImagePersistanceUtil = ImagePersistanceUtil.getInstance();
            for (index in 0...generatedBufferedImageArray.length) {
                imagePersistanceUtil.saveWithBatik(FileWrapperUtil.wrapFile(files[index]), generatedBufferedImageArray[index]);
            }
            jouter.getParent().repaint();
        } catch (e : haxe.Exception) {
            logUtil.put(jouter.commonStrings.EXCEPTION, this, jouter.commonStrings.RUN, e);
        }
    }

}

