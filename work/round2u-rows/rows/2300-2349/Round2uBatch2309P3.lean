import Round2uBatch2309Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2309G144 : Budget r2309Packed 2309 r2309Den 2304 16 28 := by decide +kernel
private theorem r2309G145 : Budget r2309Packed 2309 r2309Den 2320 16 19 := by decide +kernel
private theorem r2309G146 : Budget r2309Packed 2309 r2309Den 2336 16 16 := by decide +kernel
private theorem r2309G147 : Budget r2309Packed 2309 r2309Den 2352 16 7 := by decide +kernel
private theorem r2309G148 : Budget r2309Packed 2309 r2309Den 2368 16 9 := by decide +kernel
private theorem r2309G149 : Budget r2309Packed 2309 r2309Den 2384 16 3 := by decide +kernel
private theorem r2309G150 : Budget r2309Packed 2309 r2309Den 2400 16 4 := by decide +kernel
private theorem r2309G151 : Budget r2309Packed 2309 r2309Den 2416 16 3 := by decide +kernel
private theorem r2309G152 : Budget r2309Packed 2309 r2309Den 2432 16 3 := by decide +kernel
private theorem r2309G153 : Budget r2309Packed 2309 r2309Den 2448 16 2 := by decide +kernel
private theorem r2309G154 : Budget r2309Packed 2309 r2309Den 2464 16 2 := by decide +kernel
private theorem r2309G155 : Budget r2309Packed 2309 r2309Den 2480 16 2 := by decide +kernel
private theorem r2309G156 : Budget r2309Packed 2309 r2309Den 2496 16 3 := by decide +kernel
private theorem r2309G157 : Budget r2309Packed 2309 r2309Den 2512 16 4 := by decide +kernel
private theorem r2309G158 : Budget r2309Packed 2309 r2309Den 2528 16 2 := by decide +kernel
private theorem r2309G159 : Budget r2309Packed 2309 r2309Den 2544 16 5 := by decide +kernel
private theorem r2309G160 : Budget r2309Packed 2309 r2309Den 2560 16 6 := by decide +kernel
private theorem r2309G161 : Budget r2309Packed 2309 r2309Den 2576 16 4 := by decide +kernel
private theorem r2309G162 : Budget r2309Packed 2309 r2309Den 2592 16 7 := by decide +kernel
private theorem r2309G163 : Budget r2309Packed 2309 r2309Den 2608 16 11 := by decide +kernel
private theorem r2309G164 : Budget r2309Packed 2309 r2309Den 2624 16 13 := by decide +kernel
private theorem r2309G165 : Budget r2309Packed 2309 r2309Den 2640 16 11 := by decide +kernel
private theorem r2309G166 : Budget r2309Packed 2309 r2309Den 2656 16 12 := by decide +kernel
private theorem r2309G167 : Budget r2309Packed 2309 r2309Den 2672 16 11 := by decide +kernel
private theorem r2309G168 : Budget r2309Packed 2309 r2309Den 2688 16 1 := by decide +kernel
private theorem r2309G169 : Budget r2309Packed 2309 r2309Den 2704 4 0 := by decide +kernel
private theorem r2309S2304N32 : Budget r2309Packed 2309 r2309Den 2304 32 47 := @join r2309Packed 2309 r2309Den 2304 16 16 28 19 r2309G144 r2309G145
private theorem r2309S2336N32 : Budget r2309Packed 2309 r2309Den 2336 32 23 := @join r2309Packed 2309 r2309Den 2336 16 16 16 7 r2309G146 r2309G147
private theorem r2309S2368N32 : Budget r2309Packed 2309 r2309Den 2368 32 12 := @join r2309Packed 2309 r2309Den 2368 16 16 9 3 r2309G148 r2309G149
private theorem r2309S2400N32 : Budget r2309Packed 2309 r2309Den 2400 32 7 := @join r2309Packed 2309 r2309Den 2400 16 16 4 3 r2309G150 r2309G151
private theorem r2309S2432N32 : Budget r2309Packed 2309 r2309Den 2432 32 5 := @join r2309Packed 2309 r2309Den 2432 16 16 3 2 r2309G152 r2309G153
private theorem r2309S2464N32 : Budget r2309Packed 2309 r2309Den 2464 32 4 := @join r2309Packed 2309 r2309Den 2464 16 16 2 2 r2309G154 r2309G155
private theorem r2309S2496N32 : Budget r2309Packed 2309 r2309Den 2496 32 7 := @join r2309Packed 2309 r2309Den 2496 16 16 3 4 r2309G156 r2309G157
private theorem r2309S2528N32 : Budget r2309Packed 2309 r2309Den 2528 32 7 := @join r2309Packed 2309 r2309Den 2528 16 16 2 5 r2309G158 r2309G159
private theorem r2309S2560N32 : Budget r2309Packed 2309 r2309Den 2560 32 10 := @join r2309Packed 2309 r2309Den 2560 16 16 6 4 r2309G160 r2309G161
private theorem r2309S2592N32 : Budget r2309Packed 2309 r2309Den 2592 32 18 := @join r2309Packed 2309 r2309Den 2592 16 16 7 11 r2309G162 r2309G163
private theorem r2309S2624N32 : Budget r2309Packed 2309 r2309Den 2624 32 24 := @join r2309Packed 2309 r2309Den 2624 16 16 13 11 r2309G164 r2309G165
private theorem r2309S2656N32 : Budget r2309Packed 2309 r2309Den 2656 32 23 := @join r2309Packed 2309 r2309Den 2656 16 16 12 11 r2309G166 r2309G167
private theorem r2309S2688N20 : Budget r2309Packed 2309 r2309Den 2688 20 1 := @join r2309Packed 2309 r2309Den 2688 16 4 1 0 r2309G168 r2309G169
private theorem r2309S2304N64 : Budget r2309Packed 2309 r2309Den 2304 64 70 := @join r2309Packed 2309 r2309Den 2304 32 32 47 23 r2309S2304N32 r2309S2336N32
private theorem r2309S2368N64 : Budget r2309Packed 2309 r2309Den 2368 64 19 := @join r2309Packed 2309 r2309Den 2368 32 32 12 7 r2309S2368N32 r2309S2400N32
private theorem r2309S2432N64 : Budget r2309Packed 2309 r2309Den 2432 64 9 := @join r2309Packed 2309 r2309Den 2432 32 32 5 4 r2309S2432N32 r2309S2464N32
private theorem r2309S2496N64 : Budget r2309Packed 2309 r2309Den 2496 64 14 := @join r2309Packed 2309 r2309Den 2496 32 32 7 7 r2309S2496N32 r2309S2528N32
private theorem r2309S2560N64 : Budget r2309Packed 2309 r2309Den 2560 64 28 := @join r2309Packed 2309 r2309Den 2560 32 32 10 18 r2309S2560N32 r2309S2592N32
private theorem r2309S2624N64 : Budget r2309Packed 2309 r2309Den 2624 64 47 := @join r2309Packed 2309 r2309Den 2624 32 32 24 23 r2309S2624N32 r2309S2656N32
private theorem r2309S2304N128 : Budget r2309Packed 2309 r2309Den 2304 128 89 := @join r2309Packed 2309 r2309Den 2304 64 64 70 19 r2309S2304N64 r2309S2368N64
private theorem r2309S2432N128 : Budget r2309Packed 2309 r2309Den 2432 128 23 := @join r2309Packed 2309 r2309Den 2432 64 64 9 14 r2309S2432N64 r2309S2496N64
private theorem r2309S2560N128 : Budget r2309Packed 2309 r2309Den 2560 128 75 := @join r2309Packed 2309 r2309Den 2560 64 64 28 47 r2309S2560N64 r2309S2624N64
private theorem r2309S2304N256 : Budget r2309Packed 2309 r2309Den 2304 256 112 := @join r2309Packed 2309 r2309Den 2304 128 128 89 23 r2309S2304N128 r2309S2432N128
private theorem r2309S2560N148 : Budget r2309Packed 2309 r2309Den 2560 148 76 := @join r2309Packed 2309 r2309Den 2560 128 20 75 1 r2309S2560N128 r2309S2688N20
private theorem r2309S2304N404 : Budget r2309Packed 2309 r2309Den 2304 404 188 := @join r2309Packed 2309 r2309Den 2304 256 148 112 76 r2309S2304N256 r2309S2560N148
theorem r2309Part3 : Budget r2309Packed 2309 r2309Den 2304 404 188 := r2309S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
