import Round2uBatch0674Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0674G144 : Budget r0674Packed 674 r0674Den 2304 16 1 := by decide +kernel
private theorem r0674G145 : Budget r0674Packed 674 r0674Den 2320 16 1 := by decide +kernel
private theorem r0674G146 : Budget r0674Packed 674 r0674Den 2336 16 1 := by decide +kernel
private theorem r0674G147 : Budget r0674Packed 674 r0674Den 2352 16 1 := by decide +kernel
private theorem r0674G148 : Budget r0674Packed 674 r0674Den 2368 16 1 := by decide +kernel
private theorem r0674G149 : Budget r0674Packed 674 r0674Den 2384 16 1 := by decide +kernel
private theorem r0674G150 : Budget r0674Packed 674 r0674Den 2400 16 1 := by decide +kernel
private theorem r0674G151 : Budget r0674Packed 674 r0674Den 2416 16 1 := by decide +kernel
private theorem r0674G152 : Budget r0674Packed 674 r0674Den 2432 16 1 := by decide +kernel
private theorem r0674G153 : Budget r0674Packed 674 r0674Den 2448 16 1 := by decide +kernel
private theorem r0674G154 : Budget r0674Packed 674 r0674Den 2464 16 1 := by decide +kernel
private theorem r0674G155 : Budget r0674Packed 674 r0674Den 2480 16 1 := by decide +kernel
private theorem r0674G156 : Budget r0674Packed 674 r0674Den 2496 16 1 := by decide +kernel
private theorem r0674G157 : Budget r0674Packed 674 r0674Den 2512 16 1 := by decide +kernel
private theorem r0674G158 : Budget r0674Packed 674 r0674Den 2528 16 1 := by decide +kernel
private theorem r0674G159 : Budget r0674Packed 674 r0674Den 2544 16 1 := by decide +kernel
private theorem r0674G160 : Budget r0674Packed 674 r0674Den 2560 16 1 := by decide +kernel
private theorem r0674G161 : Budget r0674Packed 674 r0674Den 2576 16 1 := by decide +kernel
private theorem r0674G162 : Budget r0674Packed 674 r0674Den 2592 16 1 := by decide +kernel
private theorem r0674G163 : Budget r0674Packed 674 r0674Den 2608 16 1 := by decide +kernel
private theorem r0674G164 : Budget r0674Packed 674 r0674Den 2624 16 1 := by decide +kernel
private theorem r0674G165 : Budget r0674Packed 674 r0674Den 2640 16 1 := by decide +kernel
private theorem r0674G166 : Budget r0674Packed 674 r0674Den 2656 16 1 := by decide +kernel
private theorem r0674G167 : Budget r0674Packed 674 r0674Den 2672 16 1 := by decide +kernel
private theorem r0674G168 : Budget r0674Packed 674 r0674Den 2688 16 1 := by decide +kernel
private theorem r0674G169 : Budget r0674Packed 674 r0674Den 2704 4 0 := by decide +kernel
private theorem r0674S2304N32 : Budget r0674Packed 674 r0674Den 2304 32 2 := @join r0674Packed 674 r0674Den 2304 16 16 1 1 r0674G144 r0674G145
private theorem r0674S2336N32 : Budget r0674Packed 674 r0674Den 2336 32 2 := @join r0674Packed 674 r0674Den 2336 16 16 1 1 r0674G146 r0674G147
private theorem r0674S2368N32 : Budget r0674Packed 674 r0674Den 2368 32 2 := @join r0674Packed 674 r0674Den 2368 16 16 1 1 r0674G148 r0674G149
private theorem r0674S2400N32 : Budget r0674Packed 674 r0674Den 2400 32 2 := @join r0674Packed 674 r0674Den 2400 16 16 1 1 r0674G150 r0674G151
private theorem r0674S2432N32 : Budget r0674Packed 674 r0674Den 2432 32 2 := @join r0674Packed 674 r0674Den 2432 16 16 1 1 r0674G152 r0674G153
private theorem r0674S2464N32 : Budget r0674Packed 674 r0674Den 2464 32 2 := @join r0674Packed 674 r0674Den 2464 16 16 1 1 r0674G154 r0674G155
private theorem r0674S2496N32 : Budget r0674Packed 674 r0674Den 2496 32 2 := @join r0674Packed 674 r0674Den 2496 16 16 1 1 r0674G156 r0674G157
private theorem r0674S2528N32 : Budget r0674Packed 674 r0674Den 2528 32 2 := @join r0674Packed 674 r0674Den 2528 16 16 1 1 r0674G158 r0674G159
private theorem r0674S2560N32 : Budget r0674Packed 674 r0674Den 2560 32 2 := @join r0674Packed 674 r0674Den 2560 16 16 1 1 r0674G160 r0674G161
private theorem r0674S2592N32 : Budget r0674Packed 674 r0674Den 2592 32 2 := @join r0674Packed 674 r0674Den 2592 16 16 1 1 r0674G162 r0674G163
private theorem r0674S2624N32 : Budget r0674Packed 674 r0674Den 2624 32 2 := @join r0674Packed 674 r0674Den 2624 16 16 1 1 r0674G164 r0674G165
private theorem r0674S2656N32 : Budget r0674Packed 674 r0674Den 2656 32 2 := @join r0674Packed 674 r0674Den 2656 16 16 1 1 r0674G166 r0674G167
private theorem r0674S2688N20 : Budget r0674Packed 674 r0674Den 2688 20 1 := @join r0674Packed 674 r0674Den 2688 16 4 1 0 r0674G168 r0674G169
private theorem r0674S2304N64 : Budget r0674Packed 674 r0674Den 2304 64 4 := @join r0674Packed 674 r0674Den 2304 32 32 2 2 r0674S2304N32 r0674S2336N32
private theorem r0674S2368N64 : Budget r0674Packed 674 r0674Den 2368 64 4 := @join r0674Packed 674 r0674Den 2368 32 32 2 2 r0674S2368N32 r0674S2400N32
private theorem r0674S2432N64 : Budget r0674Packed 674 r0674Den 2432 64 4 := @join r0674Packed 674 r0674Den 2432 32 32 2 2 r0674S2432N32 r0674S2464N32
private theorem r0674S2496N64 : Budget r0674Packed 674 r0674Den 2496 64 4 := @join r0674Packed 674 r0674Den 2496 32 32 2 2 r0674S2496N32 r0674S2528N32
private theorem r0674S2560N64 : Budget r0674Packed 674 r0674Den 2560 64 4 := @join r0674Packed 674 r0674Den 2560 32 32 2 2 r0674S2560N32 r0674S2592N32
private theorem r0674S2624N64 : Budget r0674Packed 674 r0674Den 2624 64 4 := @join r0674Packed 674 r0674Den 2624 32 32 2 2 r0674S2624N32 r0674S2656N32
private theorem r0674S2304N128 : Budget r0674Packed 674 r0674Den 2304 128 8 := @join r0674Packed 674 r0674Den 2304 64 64 4 4 r0674S2304N64 r0674S2368N64
private theorem r0674S2432N128 : Budget r0674Packed 674 r0674Den 2432 128 8 := @join r0674Packed 674 r0674Den 2432 64 64 4 4 r0674S2432N64 r0674S2496N64
private theorem r0674S2560N128 : Budget r0674Packed 674 r0674Den 2560 128 8 := @join r0674Packed 674 r0674Den 2560 64 64 4 4 r0674S2560N64 r0674S2624N64
private theorem r0674S2304N256 : Budget r0674Packed 674 r0674Den 2304 256 16 := @join r0674Packed 674 r0674Den 2304 128 128 8 8 r0674S2304N128 r0674S2432N128
private theorem r0674S2560N148 : Budget r0674Packed 674 r0674Den 2560 148 9 := @join r0674Packed 674 r0674Den 2560 128 20 8 1 r0674S2560N128 r0674S2688N20
private theorem r0674S2304N404 : Budget r0674Packed 674 r0674Den 2304 404 25 := @join r0674Packed 674 r0674Den 2304 256 148 16 9 r0674S2304N256 r0674S2560N148
theorem r0674Part3 : Budget r0674Packed 674 r0674Den 2304 404 25 := r0674S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
