import Round2uBatch2522Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2522G144 : Budget r2522Packed 2522 r2522Den 2304 16 1 := by decide +kernel
private theorem r2522G145 : Budget r2522Packed 2522 r2522Den 2320 16 1 := by decide +kernel
private theorem r2522G146 : Budget r2522Packed 2522 r2522Den 2336 16 1 := by decide +kernel
private theorem r2522G147 : Budget r2522Packed 2522 r2522Den 2352 16 1 := by decide +kernel
private theorem r2522G148 : Budget r2522Packed 2522 r2522Den 2368 16 4 := by decide +kernel
private theorem r2522G149 : Budget r2522Packed 2522 r2522Den 2384 16 168 := by decide +kernel
private theorem r2522G150 : Budget r2522Packed 2522 r2522Den 2400 16 139 := by decide +kernel
private theorem r2522G151 : Budget r2522Packed 2522 r2522Den 2416 16 257 := by decide +kernel
private theorem r2522G152 : Budget r2522Packed 2522 r2522Den 2432 16 114 := by decide +kernel
private theorem r2522G153 : Budget r2522Packed 2522 r2522Den 2448 16 112 := by decide +kernel
private theorem r2522G154 : Budget r2522Packed 2522 r2522Den 2464 16 68 := by decide +kernel
private theorem r2522G155 : Budget r2522Packed 2522 r2522Den 2480 16 159 := by decide +kernel
private theorem r2522G156 : Budget r2522Packed 2522 r2522Den 2496 16 134 := by decide +kernel
private theorem r2522G157 : Budget r2522Packed 2522 r2522Den 2512 16 180 := by decide +kernel
private theorem r2522G158 : Budget r2522Packed 2522 r2522Den 2528 16 161 := by decide +kernel
private theorem r2522G159 : Budget r2522Packed 2522 r2522Den 2544 16 170 := by decide +kernel
private theorem r2522G160 : Budget r2522Packed 2522 r2522Den 2560 16 189 := by decide +kernel
private theorem r2522G161 : Budget r2522Packed 2522 r2522Den 2576 16 339 := by decide +kernel
private theorem r2522G162 : Budget r2522Packed 2522 r2522Den 2592 16 437 := by decide +kernel
private theorem r2522G163 : Budget r2522Packed 2522 r2522Den 2608 16 293 := by decide +kernel
private theorem r2522G164 : Budget r2522Packed 2522 r2522Den 2624 16 892 := by decide +kernel
private theorem r2522G165 : Budget r2522Packed 2522 r2522Den 2640 16 873 := by decide +kernel
private theorem r2522G166 : Budget r2522Packed 2522 r2522Den 2656 16 1250 := by decide +kernel
private theorem r2522G167 : Budget r2522Packed 2522 r2522Den 2672 16 641 := by decide +kernel
private theorem r2522G168 : Budget r2522Packed 2522 r2522Den 2688 16 21 := by decide +kernel
private theorem r2522G169 : Budget r2522Packed 2522 r2522Den 2704 4 0 := by decide +kernel
private theorem r2522S2304N32 : Budget r2522Packed 2522 r2522Den 2304 32 2 := @join r2522Packed 2522 r2522Den 2304 16 16 1 1 r2522G144 r2522G145
private theorem r2522S2336N32 : Budget r2522Packed 2522 r2522Den 2336 32 2 := @join r2522Packed 2522 r2522Den 2336 16 16 1 1 r2522G146 r2522G147
private theorem r2522S2368N32 : Budget r2522Packed 2522 r2522Den 2368 32 172 := @join r2522Packed 2522 r2522Den 2368 16 16 4 168 r2522G148 r2522G149
private theorem r2522S2400N32 : Budget r2522Packed 2522 r2522Den 2400 32 396 := @join r2522Packed 2522 r2522Den 2400 16 16 139 257 r2522G150 r2522G151
private theorem r2522S2432N32 : Budget r2522Packed 2522 r2522Den 2432 32 226 := @join r2522Packed 2522 r2522Den 2432 16 16 114 112 r2522G152 r2522G153
private theorem r2522S2464N32 : Budget r2522Packed 2522 r2522Den 2464 32 227 := @join r2522Packed 2522 r2522Den 2464 16 16 68 159 r2522G154 r2522G155
private theorem r2522S2496N32 : Budget r2522Packed 2522 r2522Den 2496 32 314 := @join r2522Packed 2522 r2522Den 2496 16 16 134 180 r2522G156 r2522G157
private theorem r2522S2528N32 : Budget r2522Packed 2522 r2522Den 2528 32 331 := @join r2522Packed 2522 r2522Den 2528 16 16 161 170 r2522G158 r2522G159
private theorem r2522S2560N32 : Budget r2522Packed 2522 r2522Den 2560 32 528 := @join r2522Packed 2522 r2522Den 2560 16 16 189 339 r2522G160 r2522G161
private theorem r2522S2592N32 : Budget r2522Packed 2522 r2522Den 2592 32 730 := @join r2522Packed 2522 r2522Den 2592 16 16 437 293 r2522G162 r2522G163
private theorem r2522S2624N32 : Budget r2522Packed 2522 r2522Den 2624 32 1765 := @join r2522Packed 2522 r2522Den 2624 16 16 892 873 r2522G164 r2522G165
private theorem r2522S2656N32 : Budget r2522Packed 2522 r2522Den 2656 32 1891 := @join r2522Packed 2522 r2522Den 2656 16 16 1250 641 r2522G166 r2522G167
private theorem r2522S2688N20 : Budget r2522Packed 2522 r2522Den 2688 20 21 := @join r2522Packed 2522 r2522Den 2688 16 4 21 0 r2522G168 r2522G169
private theorem r2522S2304N64 : Budget r2522Packed 2522 r2522Den 2304 64 4 := @join r2522Packed 2522 r2522Den 2304 32 32 2 2 r2522S2304N32 r2522S2336N32
private theorem r2522S2368N64 : Budget r2522Packed 2522 r2522Den 2368 64 568 := @join r2522Packed 2522 r2522Den 2368 32 32 172 396 r2522S2368N32 r2522S2400N32
private theorem r2522S2432N64 : Budget r2522Packed 2522 r2522Den 2432 64 453 := @join r2522Packed 2522 r2522Den 2432 32 32 226 227 r2522S2432N32 r2522S2464N32
private theorem r2522S2496N64 : Budget r2522Packed 2522 r2522Den 2496 64 645 := @join r2522Packed 2522 r2522Den 2496 32 32 314 331 r2522S2496N32 r2522S2528N32
private theorem r2522S2560N64 : Budget r2522Packed 2522 r2522Den 2560 64 1258 := @join r2522Packed 2522 r2522Den 2560 32 32 528 730 r2522S2560N32 r2522S2592N32
private theorem r2522S2624N64 : Budget r2522Packed 2522 r2522Den 2624 64 3656 := @join r2522Packed 2522 r2522Den 2624 32 32 1765 1891 r2522S2624N32 r2522S2656N32
private theorem r2522S2304N128 : Budget r2522Packed 2522 r2522Den 2304 128 572 := @join r2522Packed 2522 r2522Den 2304 64 64 4 568 r2522S2304N64 r2522S2368N64
private theorem r2522S2432N128 : Budget r2522Packed 2522 r2522Den 2432 128 1098 := @join r2522Packed 2522 r2522Den 2432 64 64 453 645 r2522S2432N64 r2522S2496N64
private theorem r2522S2560N128 : Budget r2522Packed 2522 r2522Den 2560 128 4914 := @join r2522Packed 2522 r2522Den 2560 64 64 1258 3656 r2522S2560N64 r2522S2624N64
private theorem r2522S2304N256 : Budget r2522Packed 2522 r2522Den 2304 256 1670 := @join r2522Packed 2522 r2522Den 2304 128 128 572 1098 r2522S2304N128 r2522S2432N128
private theorem r2522S2560N148 : Budget r2522Packed 2522 r2522Den 2560 148 4935 := @join r2522Packed 2522 r2522Den 2560 128 20 4914 21 r2522S2560N128 r2522S2688N20
private theorem r2522S2304N404 : Budget r2522Packed 2522 r2522Den 2304 404 6605 := @join r2522Packed 2522 r2522Den 2304 256 148 1670 4935 r2522S2304N256 r2522S2560N148
theorem r2522Part3 : Budget r2522Packed 2522 r2522Den 2304 404 6605 := r2522S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
