public class RemovedExcessAmountFromReq {
    
   /* public static void removeexess (){
        	List<Integer> Excess = new List<Integer>{38234, 24787};
            List<Integer> req = new List<Integer>{69350, 302};
            List<Integer> SumedExcess = new List<Integer>();
            Integer SumedvalEx=0;
            List<Integer> SumedReq = new List<Integer>();
            Integer Sumedvalreq=0;
                for(Integer value : Excess){
                    SumedvalEx +=value;
                 }
                SumedExcess.add(SumedvalEx);
        		system.debug('SumedExcess :'+SumedExcess);
        
                for(Integer value : req){
                    Sumedvalreq +=value;
                 }
        		SumedReq.add(Sumedvalreq);
                system.debug('SumedReq :'+SumedReq);
        
				integer	remval=0;
                List<Integer> remainingValues = new List<Integer>();

                for(Integer value : SumedExcess) {
                    for(Integer reqValue : SumedReq) {
                           remval = value - reqValue;
                        }
                    }
        remainingValues.add(remval);
        System.debug('Remaining Values in Excess List: ' + remainingValues);
        
    }*/
    
    public static List<Integer> removeExcess(List<Integer> excessList, List<Integer> reqList) {
        List<Integer> remainingValues = new List<Integer>();
        List<Integer> excessSumList = new List<Integer>();
        Integer excessSum = 0;
        for(Integer value : excessList) {
            excessSum += value;
        }
        excessSumList.add(excessSum);
        System.debug('SumedExcess: ' + excessSumList);
        
        List<Integer> reqSumList = new List<Integer>();
        Integer reqSum = 0;
        for(Integer value : reqList) {
            reqSum += value;
        }
        reqSumList.add(reqSum);
        System.debug('SumedReq: ' + reqSumList);
        
        Integer remainingValue = 0;
        for(Integer value : excessSumList) {
            for(Integer reqValue : reqSumList) {
                remainingValue = value - reqValue;
            }
        }
        
        remainingValues.add(remainingValue);
        System.debug('Remaining Values in Excess List: ' + remainingValues);
        
        return remainingValues;
    }
    

   
}