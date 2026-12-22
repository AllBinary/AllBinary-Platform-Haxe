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
import org.allbinary.graphics.displayable.CanvasStrings;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.AbFile;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.media.image.ImagePersistanceUtil;
import org.allbinary.media.image.ImageProcessorInput;
import org.allbinary.media.image.ImageProcessorInputCompositeInterface;
import org.allbinary.media.image.ImageUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
//import java.awt.event.ActionEvent;
//import java.awt.event.ActionListener;
//import javax.swing.GroupLayout;
//import javax.swing.JButton;
//import javax.swing.JPanel;

@:allow(org.allbinary.image.gui) class CreateIconImagesJPanel_Anon_process_1 extends Thread {
    public var jouter : CreateIconImagesJPanel;
    public function new(jouter : CreateIconImagesJPanel) {
        super();
        this.jouter = jouter;
    }

    public override function run() : Void {
        final logUtil : LogUtil = LogUtil.getInstance();
        try {
            final imageUtil : ImageUtil = ImageUtil.getInstance();
            final stringMaker : StringMaker = new StringMaker();
            final imageProcessorInput : ImageProcessorInput = jouter.getImageProcessorInput();
            final files : haxe.ds.Vector<File> = imageProcessorInput.getFiles();
            final iconWidthList : BasicArrayList = new BasicArrayListD();
            final iconHeightList : BasicArrayList = new BasicArrayListD();
            iconWidthList.add(864);
            iconHeightList.add(864);
            final ANDROID : String = "android-icon-";
            final IOS : String = "ios-icon-";
            final size : Int = iconWidthList.size();
            var width : Int = 0;
            var height : Int = 0;
            for (index2 in 0...size) {
                width = jre.lang.JavaObject.intValue(((cast iconWidthList.get(index2) : Null<Int>)));
                height = jre.lang.JavaObject.intValue(((cast iconHeightList.get(index2) : Null<Int>)));
                var generatedBufferedImageArray : haxe.ds.Vector<BufferedImage> = imageUtil.createBufferedImage3(imageProcessorInput.getBufferedImageArray(), width, height, true);
                final imagePersistanceUtil : ImagePersistanceUtil = ImagePersistanceUtil.getInstance();
                for (index in 0...generatedBufferedImageArray.length) {
                    final filePath : String = files[index].getAbsolutePath();
                    final endIndex : Int = filePath.lastIndexOf(String.fromCharCode("\\".code));
                    final path : String = filePath.substring(0, endIndex + 1);
                    stringMaker.delete(0, stringMaker.length());
                    stringMaker.append(path).append(ANDROID).appendint(width).append(CanvasStrings.getInstance()._PNG);
                    var newFilePath : String = Std.string(stringMaker);
                    imagePersistanceUtil.saveWithBatik(AbFile.createAbFile(newFilePath), generatedBufferedImageArray[index]);
                    stringMaker.delete(0, stringMaker.length());
                    stringMaker.append(path).append(IOS).appendint(width).append(CanvasStrings.getInstance()._PNG);
                    newFilePath = Std.string(stringMaker);
                    imagePersistanceUtil.saveWithBatik(AbFile.createAbFile(newFilePath), generatedBufferedImageArray[index]);
                }
            }
            jouter.getParent().repaint();
        } catch (e : haxe.Exception) {
            logUtil.put(jouter.commonStrings.EXCEPTION, this, jouter.commonStrings.RUN, e);
        }
    }

}

