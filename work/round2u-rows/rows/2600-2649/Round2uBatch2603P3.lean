import Round2uBatch2603Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2603G144 : Budget r2603Packed 2603 r2603Den 2304 16 1 := by decide +kernel
private theorem r2603G145 : Budget r2603Packed 2603 r2603Den 2320 16 1 := by decide +kernel
private theorem r2603G146 : Budget r2603Packed 2603 r2603Den 2336 16 1 := by decide +kernel
private theorem r2603G147 : Budget r2603Packed 2603 r2603Den 2352 16 1 := by decide +kernel
private theorem r2603G148 : Budget r2603Packed 2603 r2603Den 2368 16 1 := by decide +kernel
private theorem r2603G149 : Budget r2603Packed 2603 r2603Den 2384 16 9 := by decide +kernel
private theorem r2603G150 : Budget r2603Packed 2603 r2603Den 2400 16 7 := by decide +kernel
private theorem r2603G151 : Budget r2603Packed 2603 r2603Den 2416 16 9 := by decide +kernel
private theorem r2603G152 : Budget r2603Packed 2603 r2603Den 2432 16 9 := by decide +kernel
private theorem r2603G153 : Budget r2603Packed 2603 r2603Den 2448 16 4 := by decide +kernel
private theorem r2603G154 : Budget r2603Packed 2603 r2603Den 2464 16 7 := by decide +kernel
private theorem r2603G155 : Budget r2603Packed 2603 r2603Den 2480 16 4 := by decide +kernel
private theorem r2603G156 : Budget r2603Packed 2603 r2603Den 2496 16 5 := by decide +kernel
private theorem r2603G157 : Budget r2603Packed 2603 r2603Den 2512 16 12 := by decide +kernel
private theorem r2603G158 : Budget r2603Packed 2603 r2603Den 2528 16 20 := by decide +kernel
private theorem r2603G159 : Budget r2603Packed 2603 r2603Den 2544 16 29 := by decide +kernel
private theorem r2603G160 : Budget r2603Packed 2603 r2603Den 2560 16 84 := by decide +kernel
private theorem r2603G161 : Budget r2603Packed 2603 r2603Den 2576 16 208 := by decide +kernel
private theorem r2603G162 : Budget r2603Packed 2603 r2603Den 2592 16 184 := by decide +kernel
private theorem r2603G163 : Budget r2603Packed 2603 r2603Den 2608 16 32 := by decide +kernel
private theorem r2603G164 : Budget r2603Packed 2603 r2603Den 2624 16 28 := by decide +kernel
private theorem r2603G165 : Budget r2603Packed 2603 r2603Den 2640 16 36 := by decide +kernel
private theorem r2603G166 : Budget r2603Packed 2603 r2603Den 2656 16 55 := by decide +kernel
private theorem r2603G167 : Budget r2603Packed 2603 r2603Den 2672 16 64 := by decide +kernel
private theorem r2603G168 : Budget r2603Packed 2603 r2603Den 2688 16 1 := by decide +kernel
private theorem r2603G169 : Budget r2603Packed 2603 r2603Den 2704 4 0 := by decide +kernel
private theorem r2603S2304N32 : Budget r2603Packed 2603 r2603Den 2304 32 2 := @join r2603Packed 2603 r2603Den 2304 16 16 1 1 r2603G144 r2603G145
private theorem r2603S2336N32 : Budget r2603Packed 2603 r2603Den 2336 32 2 := @join r2603Packed 2603 r2603Den 2336 16 16 1 1 r2603G146 r2603G147
private theorem r2603S2368N32 : Budget r2603Packed 2603 r2603Den 2368 32 10 := @join r2603Packed 2603 r2603Den 2368 16 16 1 9 r2603G148 r2603G149
private theorem r2603S2400N32 : Budget r2603Packed 2603 r2603Den 2400 32 16 := @join r2603Packed 2603 r2603Den 2400 16 16 7 9 r2603G150 r2603G151
private theorem r2603S2432N32 : Budget r2603Packed 2603 r2603Den 2432 32 13 := @join r2603Packed 2603 r2603Den 2432 16 16 9 4 r2603G152 r2603G153
private theorem r2603S2464N32 : Budget r2603Packed 2603 r2603Den 2464 32 11 := @join r2603Packed 2603 r2603Den 2464 16 16 7 4 r2603G154 r2603G155
private theorem r2603S2496N32 : Budget r2603Packed 2603 r2603Den 2496 32 17 := @join r2603Packed 2603 r2603Den 2496 16 16 5 12 r2603G156 r2603G157
private theorem r2603S2528N32 : Budget r2603Packed 2603 r2603Den 2528 32 49 := @join r2603Packed 2603 r2603Den 2528 16 16 20 29 r2603G158 r2603G159
private theorem r2603S2560N32 : Budget r2603Packed 2603 r2603Den 2560 32 292 := @join r2603Packed 2603 r2603Den 2560 16 16 84 208 r2603G160 r2603G161
private theorem r2603S2592N32 : Budget r2603Packed 2603 r2603Den 2592 32 216 := @join r2603Packed 2603 r2603Den 2592 16 16 184 32 r2603G162 r2603G163
private theorem r2603S2624N32 : Budget r2603Packed 2603 r2603Den 2624 32 64 := @join r2603Packed 2603 r2603Den 2624 16 16 28 36 r2603G164 r2603G165
private theorem r2603S2656N32 : Budget r2603Packed 2603 r2603Den 2656 32 119 := @join r2603Packed 2603 r2603Den 2656 16 16 55 64 r2603G166 r2603G167
private theorem r2603S2688N20 : Budget r2603Packed 2603 r2603Den 2688 20 1 := @join r2603Packed 2603 r2603Den 2688 16 4 1 0 r2603G168 r2603G169
private theorem r2603S2304N64 : Budget r2603Packed 2603 r2603Den 2304 64 4 := @join r2603Packed 2603 r2603Den 2304 32 32 2 2 r2603S2304N32 r2603S2336N32
private theorem r2603S2368N64 : Budget r2603Packed 2603 r2603Den 2368 64 26 := @join r2603Packed 2603 r2603Den 2368 32 32 10 16 r2603S2368N32 r2603S2400N32
private theorem r2603S2432N64 : Budget r2603Packed 2603 r2603Den 2432 64 24 := @join r2603Packed 2603 r2603Den 2432 32 32 13 11 r2603S2432N32 r2603S2464N32
private theorem r2603S2496N64 : Budget r2603Packed 2603 r2603Den 2496 64 66 := @join r2603Packed 2603 r2603Den 2496 32 32 17 49 r2603S2496N32 r2603S2528N32
private theorem r2603S2560N64 : Budget r2603Packed 2603 r2603Den 2560 64 508 := @join r2603Packed 2603 r2603Den 2560 32 32 292 216 r2603S2560N32 r2603S2592N32
private theorem r2603S2624N64 : Budget r2603Packed 2603 r2603Den 2624 64 183 := @join r2603Packed 2603 r2603Den 2624 32 32 64 119 r2603S2624N32 r2603S2656N32
private theorem r2603S2304N128 : Budget r2603Packed 2603 r2603Den 2304 128 30 := @join r2603Packed 2603 r2603Den 2304 64 64 4 26 r2603S2304N64 r2603S2368N64
private theorem r2603S2432N128 : Budget r2603Packed 2603 r2603Den 2432 128 90 := @join r2603Packed 2603 r2603Den 2432 64 64 24 66 r2603S2432N64 r2603S2496N64
private theorem r2603S2560N128 : Budget r2603Packed 2603 r2603Den 2560 128 691 := @join r2603Packed 2603 r2603Den 2560 64 64 508 183 r2603S2560N64 r2603S2624N64
private theorem r2603S2304N256 : Budget r2603Packed 2603 r2603Den 2304 256 120 := @join r2603Packed 2603 r2603Den 2304 128 128 30 90 r2603S2304N128 r2603S2432N128
private theorem r2603S2560N148 : Budget r2603Packed 2603 r2603Den 2560 148 692 := @join r2603Packed 2603 r2603Den 2560 128 20 691 1 r2603S2560N128 r2603S2688N20
private theorem r2603S2304N404 : Budget r2603Packed 2603 r2603Den 2304 404 812 := @join r2603Packed 2603 r2603Den 2304 256 148 120 692 r2603S2304N256 r2603S2560N148
theorem r2603Part3 : Budget r2603Packed 2603 r2603Den 2304 404 812 := r2603S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
