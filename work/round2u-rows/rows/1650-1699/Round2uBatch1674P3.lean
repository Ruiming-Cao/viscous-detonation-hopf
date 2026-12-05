import Round2uBatch1674Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1674G144 : Budget r1674Packed 1674 r1674Den 2304 16 1 := by decide +kernel
private theorem r1674G145 : Budget r1674Packed 1674 r1674Den 2320 16 2 := by decide +kernel
private theorem r1674G146 : Budget r1674Packed 1674 r1674Den 2336 16 1 := by decide +kernel
private theorem r1674G147 : Budget r1674Packed 1674 r1674Den 2352 16 1 := by decide +kernel
private theorem r1674G148 : Budget r1674Packed 1674 r1674Den 2368 16 1 := by decide +kernel
private theorem r1674G149 : Budget r1674Packed 1674 r1674Den 2384 16 1 := by decide +kernel
private theorem r1674G150 : Budget r1674Packed 1674 r1674Den 2400 16 1 := by decide +kernel
private theorem r1674G151 : Budget r1674Packed 1674 r1674Den 2416 16 1 := by decide +kernel
private theorem r1674G152 : Budget r1674Packed 1674 r1674Den 2432 16 1 := by decide +kernel
private theorem r1674G153 : Budget r1674Packed 1674 r1674Den 2448 16 1 := by decide +kernel
private theorem r1674G154 : Budget r1674Packed 1674 r1674Den 2464 16 1 := by decide +kernel
private theorem r1674G155 : Budget r1674Packed 1674 r1674Den 2480 16 1 := by decide +kernel
private theorem r1674G156 : Budget r1674Packed 1674 r1674Den 2496 16 1 := by decide +kernel
private theorem r1674G157 : Budget r1674Packed 1674 r1674Den 2512 16 1 := by decide +kernel
private theorem r1674G158 : Budget r1674Packed 1674 r1674Den 2528 16 1 := by decide +kernel
private theorem r1674G159 : Budget r1674Packed 1674 r1674Den 2544 16 1 := by decide +kernel
private theorem r1674G160 : Budget r1674Packed 1674 r1674Den 2560 16 1 := by decide +kernel
private theorem r1674G161 : Budget r1674Packed 1674 r1674Den 2576 16 1 := by decide +kernel
private theorem r1674G162 : Budget r1674Packed 1674 r1674Den 2592 16 1 := by decide +kernel
private theorem r1674G163 : Budget r1674Packed 1674 r1674Den 2608 16 1 := by decide +kernel
private theorem r1674G164 : Budget r1674Packed 1674 r1674Den 2624 16 1 := by decide +kernel
private theorem r1674G165 : Budget r1674Packed 1674 r1674Den 2640 16 1 := by decide +kernel
private theorem r1674G166 : Budget r1674Packed 1674 r1674Den 2656 16 1 := by decide +kernel
private theorem r1674G167 : Budget r1674Packed 1674 r1674Den 2672 16 1 := by decide +kernel
private theorem r1674G168 : Budget r1674Packed 1674 r1674Den 2688 16 1 := by decide +kernel
private theorem r1674G169 : Budget r1674Packed 1674 r1674Den 2704 4 0 := by decide +kernel
private theorem r1674S2304N32 : Budget r1674Packed 1674 r1674Den 2304 32 3 := @join r1674Packed 1674 r1674Den 2304 16 16 1 2 r1674G144 r1674G145
private theorem r1674S2336N32 : Budget r1674Packed 1674 r1674Den 2336 32 2 := @join r1674Packed 1674 r1674Den 2336 16 16 1 1 r1674G146 r1674G147
private theorem r1674S2368N32 : Budget r1674Packed 1674 r1674Den 2368 32 2 := @join r1674Packed 1674 r1674Den 2368 16 16 1 1 r1674G148 r1674G149
private theorem r1674S2400N32 : Budget r1674Packed 1674 r1674Den 2400 32 2 := @join r1674Packed 1674 r1674Den 2400 16 16 1 1 r1674G150 r1674G151
private theorem r1674S2432N32 : Budget r1674Packed 1674 r1674Den 2432 32 2 := @join r1674Packed 1674 r1674Den 2432 16 16 1 1 r1674G152 r1674G153
private theorem r1674S2464N32 : Budget r1674Packed 1674 r1674Den 2464 32 2 := @join r1674Packed 1674 r1674Den 2464 16 16 1 1 r1674G154 r1674G155
private theorem r1674S2496N32 : Budget r1674Packed 1674 r1674Den 2496 32 2 := @join r1674Packed 1674 r1674Den 2496 16 16 1 1 r1674G156 r1674G157
private theorem r1674S2528N32 : Budget r1674Packed 1674 r1674Den 2528 32 2 := @join r1674Packed 1674 r1674Den 2528 16 16 1 1 r1674G158 r1674G159
private theorem r1674S2560N32 : Budget r1674Packed 1674 r1674Den 2560 32 2 := @join r1674Packed 1674 r1674Den 2560 16 16 1 1 r1674G160 r1674G161
private theorem r1674S2592N32 : Budget r1674Packed 1674 r1674Den 2592 32 2 := @join r1674Packed 1674 r1674Den 2592 16 16 1 1 r1674G162 r1674G163
private theorem r1674S2624N32 : Budget r1674Packed 1674 r1674Den 2624 32 2 := @join r1674Packed 1674 r1674Den 2624 16 16 1 1 r1674G164 r1674G165
private theorem r1674S2656N32 : Budget r1674Packed 1674 r1674Den 2656 32 2 := @join r1674Packed 1674 r1674Den 2656 16 16 1 1 r1674G166 r1674G167
private theorem r1674S2688N20 : Budget r1674Packed 1674 r1674Den 2688 20 1 := @join r1674Packed 1674 r1674Den 2688 16 4 1 0 r1674G168 r1674G169
private theorem r1674S2304N64 : Budget r1674Packed 1674 r1674Den 2304 64 5 := @join r1674Packed 1674 r1674Den 2304 32 32 3 2 r1674S2304N32 r1674S2336N32
private theorem r1674S2368N64 : Budget r1674Packed 1674 r1674Den 2368 64 4 := @join r1674Packed 1674 r1674Den 2368 32 32 2 2 r1674S2368N32 r1674S2400N32
private theorem r1674S2432N64 : Budget r1674Packed 1674 r1674Den 2432 64 4 := @join r1674Packed 1674 r1674Den 2432 32 32 2 2 r1674S2432N32 r1674S2464N32
private theorem r1674S2496N64 : Budget r1674Packed 1674 r1674Den 2496 64 4 := @join r1674Packed 1674 r1674Den 2496 32 32 2 2 r1674S2496N32 r1674S2528N32
private theorem r1674S2560N64 : Budget r1674Packed 1674 r1674Den 2560 64 4 := @join r1674Packed 1674 r1674Den 2560 32 32 2 2 r1674S2560N32 r1674S2592N32
private theorem r1674S2624N64 : Budget r1674Packed 1674 r1674Den 2624 64 4 := @join r1674Packed 1674 r1674Den 2624 32 32 2 2 r1674S2624N32 r1674S2656N32
private theorem r1674S2304N128 : Budget r1674Packed 1674 r1674Den 2304 128 9 := @join r1674Packed 1674 r1674Den 2304 64 64 5 4 r1674S2304N64 r1674S2368N64
private theorem r1674S2432N128 : Budget r1674Packed 1674 r1674Den 2432 128 8 := @join r1674Packed 1674 r1674Den 2432 64 64 4 4 r1674S2432N64 r1674S2496N64
private theorem r1674S2560N128 : Budget r1674Packed 1674 r1674Den 2560 128 8 := @join r1674Packed 1674 r1674Den 2560 64 64 4 4 r1674S2560N64 r1674S2624N64
private theorem r1674S2304N256 : Budget r1674Packed 1674 r1674Den 2304 256 17 := @join r1674Packed 1674 r1674Den 2304 128 128 9 8 r1674S2304N128 r1674S2432N128
private theorem r1674S2560N148 : Budget r1674Packed 1674 r1674Den 2560 148 9 := @join r1674Packed 1674 r1674Den 2560 128 20 8 1 r1674S2560N128 r1674S2688N20
private theorem r1674S2304N404 : Budget r1674Packed 1674 r1674Den 2304 404 26 := @join r1674Packed 1674 r1674Den 2304 256 148 17 9 r1674S2304N256 r1674S2560N148
theorem r1674Part3 : Budget r1674Packed 1674 r1674Den 2304 404 26 := r1674S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
