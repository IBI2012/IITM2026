//*********************************************************************************************************************************************************************
/// 	Program: This macro is to process the nuclei/vasicles/cells (with cytoplasmic marker) segmentation and quantify the same in the given input folder
///		Author: Lakshmi Balasubramanian (Centre for Cellular And Molecular Platforms)
///		Input: Folder that contains images to analyse.
///		Output: User can choose the output folder, in which the results are stored. 
///		Other: The line with the comments starts with "//" in which description and instructions are given.
///		So if a line starts with "//" the program will not execute that line.
/// 	The lines that starts with "/*" will not execute until you see the "*/"
//*******************************************************************************************************************************************************************


//Turn on the Batch mode
setBatchMode(true);

//Initialization
//requires("1.54g");
close("Log");
//close("*");

//-----------------------------------Getting the input and output folder from the user
Input_loc=getDirectory("Choose an Input Directory with raw images"); 
list_file = getFileList(Input_loc); 
Output_loc = getDirectory("Choose Output Directory to save processed files");

//---This is loop to run the set of commands for the set of commands on the list of files in the input folder chosen

for (i=0; i<list_file.length; i++){
	print("\\Update0: Processing image " + (i + 1) + " of " + list_file.length);

//-----Defining the invidual filename as a individual variable every time in the loop

	filename = Input_loc+list_file[i];
    open(filename);
    imgName=getTitle();
	
//---------Steps of image processing for the everyimage data to be used
 
 //Duplicating the image and applying the filters for background subtraction	
	selectWindow(imgName);
    run("Duplicate...", "title=original");
    selectImage("original");
    image_original = getTitle();
    selectWindow(imgName);

    run("Duplicate...", " ");
    setOption("ScaleConversions", true);
    run("8-bit");
    run("Smooth");

 //Choose the autothresholding method before you run the macro for complete folder and give the method accordingly
 //Autothresholding step
    setAutoThreshold("Otsu dark");
    setOption("BlackBackground", true);
    run("Convert to Mask");
    
 //Applying binary image operations like fill holes & watershed 
 //Feel free to comment the lines based on your requirements
    
    run("Fill Holes");
    run("Watershed");
    rename("Binary");
    
 //Setting the measurements & give the image name as a variable to measure the grey value   
    run("Set Measurements...", "area perimeter shape feret's limit display redirect=" + image_original + " decimal=3");
    
//To change the particle size example nuclei or cells or vasicles of different size please change the size below accordingly
    
    run("Analyze Particles...", "size=60-Infinity display exclude include add");  
 
 //Saving the results files for the current image in the process
    saveAs("Results", Output_loc + imgName + "_Results.csv");
	roiManager("Save", Output_loc + imgName + "_RoiSet.zip");
	selectImage("Binary");
	saveAs("Tiff", Output_loc + imgName + "_Binary.tif");
	
 //Closing all the opened windows	
	run("Close All");
	close("Results");
	close("ROI Manager");
}