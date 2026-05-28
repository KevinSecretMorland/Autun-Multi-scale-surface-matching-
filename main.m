function main()
  
    close all
    clc
    
    GT = true;
    synth = false;
    create_synth = false;
    Bench = true;
    
    if(GT == false)
        synth = true;
    end
    
    if(synth)
        disp("Use method for synthetic fragments")
        if(create_synth)
            disp("Create synthetic fragments..")
            directory_frag = dir('/Users/kevin/Documents/plot code/fig_synth_2/fig_*');
            out_patch = GT_synth_match(directory_frag,true,31);
            writetable(out_patch,'out_synth_2.csv');
        end
    
        if(Bench)
            disp("Benchmark")
            directory_frag = dir('/Users/kevin/Documents/plot code/fig_synth_2/fig_*');
            out_patch = Benchmark([],directory_frag,false,31,true);
            writematrix(out_patch,'out_benchmark_synth_2.csv');
        end
    
        while(~isfile("out_smote_synth.csv"))
            fig = uifigure;
            selection = uiconfirm(fig,'out_smote_synth.csv or out_benchmark_synth.csv is missing, please create the file and process','File Operation');
            switch selection
                case 'Process'
                disp('Checking file..');
                case 'Cancel'
                return
            end
            close(fig);
        end
        
        disp("Creating hyperspace criterion..")
        % use_akde_GT("out_smote_synth.csv");
        disp("Try to match with Benchmark..")
        use_akde_Bench("out_benchmark_synth.csv");
    end
    
    if(GT)
        disp("Use method for reel fragments")
        GT_match;
        
        if(Bench)
            dir_GT = dir('/home/secret/Documents/test_workstation/plot code/GT/*.csv');
            directory_frag = dir('/home/secret/Documents/test_workstation/Save_matlab_acquisition/HK-*');
            % model = {dir_GT.name}';
            out_patch = Benchmark(dir_GT, directory_frag, true, 310, false);
            csvwrite('out_benchmark_GT_3_1_6_m.csv', out_patch);
        end
    
        while(~isfile("out_smote_GT.csv") || ~isfile("out_benchmark_GT.csv"))
            fig = uifigure;
            selection = uiconfirm(fig,'out_smote_GT.csv or out_benchmark_GT.csv is missing, please create the file and process','File Operation');
            switch selection
                case 'Process'
                disp('Checking file..');
                case 'Cancel'
                close(fig);
                return
                return
            end
            close(fig);
        end
    
        use_akde_GT('out_smote_GT.csv');
        use_akde_Bench('out_benchmark_GT.csv');
    end
end