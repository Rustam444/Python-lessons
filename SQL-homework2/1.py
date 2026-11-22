def majority_element(nums:list)->int:
    if len(nums)==0:
        return -1
    else:
        dct={}
        for i in nums:
            if i not in dct:
                dct[i]=1
            else:
                dct[i]+=1
        t=max(dct, key=dct.get)
        return t
nums=[2,2,2,2,3,3,3,5,5,5,5,5,5,5,6,7,8]
print(majority_element(nums))