class Solution:
    def findMedianSortedArrays(self, nums1: list[int], nums2: list[int]) -> float:
        self.nums1=nums1
        self.nums2=nums2
    def info(self):
        natija=self.nums1+self.nums2
        print(natija.med())
natija=Solution([1,3],[2])
natija.info()