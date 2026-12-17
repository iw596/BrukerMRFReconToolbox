function [result] = runT2PrepFittingReconstruction(params)
    %runT2PrepFittingReconstruction reconstructs bruker data acquired using
    % T2-prep module. The complex images will first be reconstructed from
    % k-space before monoexponential T2-fitting is perforned
    disp("Preparing data for reconstruction....")
    [data,TE] = prepareData(params);
    result.imgs = ifftcn(data,[1,2,3]);
    disp("Running T2 fitting....");
    Model = mono_t2;
    Model.Prot.SEdata.Mat = TE;
    T2MSMEdata = struct();
    T2MSMEdata.SEdata=double(abs(result.imgs));
    Model.options.DropFirstEcho = false;
    Model.options.OffsetTerm = false;

    T2FitResults = FitData(T2MSMEdata,Model,0);
    result.T2FitResults = T2FitResults;

end

function [data,TE] = prepareData(params)
    NRep = params.NRep;
    NCol = params.NCol;
    NLin = params.NLin;
    TE = [0; params.T2PrepTimes]; % Add zero at the start as first data is acquired without prep-time
    data = reshape(params.data,[NCol,NLin,1,NRep]);
   
end