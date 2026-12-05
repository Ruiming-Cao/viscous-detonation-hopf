import Round2uBatch2137Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2137G144 : Budget r2137Packed 2137 r2137Den 2304 16 1 := by decide +kernel
private theorem r2137G145 : Budget r2137Packed 2137 r2137Den 2320 16 1 := by decide +kernel
private theorem r2137G146 : Budget r2137Packed 2137 r2137Den 2336 16 1 := by decide +kernel
private theorem r2137G147 : Budget r2137Packed 2137 r2137Den 2352 16 1 := by decide +kernel
private theorem r2137G148 : Budget r2137Packed 2137 r2137Den 2368 16 1 := by decide +kernel
private theorem r2137G149 : Budget r2137Packed 2137 r2137Den 2384 16 1 := by decide +kernel
private theorem r2137G150 : Budget r2137Packed 2137 r2137Den 2400 16 1 := by decide +kernel
private theorem r2137G151 : Budget r2137Packed 2137 r2137Den 2416 16 1 := by decide +kernel
private theorem r2137G152 : Budget r2137Packed 2137 r2137Den 2432 16 1 := by decide +kernel
private theorem r2137G153 : Budget r2137Packed 2137 r2137Den 2448 16 1 := by decide +kernel
private theorem r2137G154 : Budget r2137Packed 2137 r2137Den 2464 16 1 := by decide +kernel
private theorem r2137G155 : Budget r2137Packed 2137 r2137Den 2480 16 1 := by decide +kernel
private theorem r2137G156 : Budget r2137Packed 2137 r2137Den 2496 16 1 := by decide +kernel
private theorem r2137G157 : Budget r2137Packed 2137 r2137Den 2512 16 1 := by decide +kernel
private theorem r2137G158 : Budget r2137Packed 2137 r2137Den 2528 16 1 := by decide +kernel
private theorem r2137G159 : Budget r2137Packed 2137 r2137Den 2544 16 1 := by decide +kernel
private theorem r2137G160 : Budget r2137Packed 2137 r2137Den 2560 16 1 := by decide +kernel
private theorem r2137G161 : Budget r2137Packed 2137 r2137Den 2576 16 1 := by decide +kernel
private theorem r2137G162 : Budget r2137Packed 2137 r2137Den 2592 16 1 := by decide +kernel
private theorem r2137G163 : Budget r2137Packed 2137 r2137Den 2608 16 1 := by decide +kernel
private theorem r2137G164 : Budget r2137Packed 2137 r2137Den 2624 16 1 := by decide +kernel
private theorem r2137G165 : Budget r2137Packed 2137 r2137Den 2640 16 1 := by decide +kernel
private theorem r2137G166 : Budget r2137Packed 2137 r2137Den 2656 16 1 := by decide +kernel
private theorem r2137G167 : Budget r2137Packed 2137 r2137Den 2672 16 1 := by decide +kernel
private theorem r2137G168 : Budget r2137Packed 2137 r2137Den 2688 16 1 := by decide +kernel
private theorem r2137G169 : Budget r2137Packed 2137 r2137Den 2704 4 0 := by decide +kernel
private theorem r2137S2304N32 : Budget r2137Packed 2137 r2137Den 2304 32 2 := @join r2137Packed 2137 r2137Den 2304 16 16 1 1 r2137G144 r2137G145
private theorem r2137S2336N32 : Budget r2137Packed 2137 r2137Den 2336 32 2 := @join r2137Packed 2137 r2137Den 2336 16 16 1 1 r2137G146 r2137G147
private theorem r2137S2368N32 : Budget r2137Packed 2137 r2137Den 2368 32 2 := @join r2137Packed 2137 r2137Den 2368 16 16 1 1 r2137G148 r2137G149
private theorem r2137S2400N32 : Budget r2137Packed 2137 r2137Den 2400 32 2 := @join r2137Packed 2137 r2137Den 2400 16 16 1 1 r2137G150 r2137G151
private theorem r2137S2432N32 : Budget r2137Packed 2137 r2137Den 2432 32 2 := @join r2137Packed 2137 r2137Den 2432 16 16 1 1 r2137G152 r2137G153
private theorem r2137S2464N32 : Budget r2137Packed 2137 r2137Den 2464 32 2 := @join r2137Packed 2137 r2137Den 2464 16 16 1 1 r2137G154 r2137G155
private theorem r2137S2496N32 : Budget r2137Packed 2137 r2137Den 2496 32 2 := @join r2137Packed 2137 r2137Den 2496 16 16 1 1 r2137G156 r2137G157
private theorem r2137S2528N32 : Budget r2137Packed 2137 r2137Den 2528 32 2 := @join r2137Packed 2137 r2137Den 2528 16 16 1 1 r2137G158 r2137G159
private theorem r2137S2560N32 : Budget r2137Packed 2137 r2137Den 2560 32 2 := @join r2137Packed 2137 r2137Den 2560 16 16 1 1 r2137G160 r2137G161
private theorem r2137S2592N32 : Budget r2137Packed 2137 r2137Den 2592 32 2 := @join r2137Packed 2137 r2137Den 2592 16 16 1 1 r2137G162 r2137G163
private theorem r2137S2624N32 : Budget r2137Packed 2137 r2137Den 2624 32 2 := @join r2137Packed 2137 r2137Den 2624 16 16 1 1 r2137G164 r2137G165
private theorem r2137S2656N32 : Budget r2137Packed 2137 r2137Den 2656 32 2 := @join r2137Packed 2137 r2137Den 2656 16 16 1 1 r2137G166 r2137G167
private theorem r2137S2688N20 : Budget r2137Packed 2137 r2137Den 2688 20 1 := @join r2137Packed 2137 r2137Den 2688 16 4 1 0 r2137G168 r2137G169
private theorem r2137S2304N64 : Budget r2137Packed 2137 r2137Den 2304 64 4 := @join r2137Packed 2137 r2137Den 2304 32 32 2 2 r2137S2304N32 r2137S2336N32
private theorem r2137S2368N64 : Budget r2137Packed 2137 r2137Den 2368 64 4 := @join r2137Packed 2137 r2137Den 2368 32 32 2 2 r2137S2368N32 r2137S2400N32
private theorem r2137S2432N64 : Budget r2137Packed 2137 r2137Den 2432 64 4 := @join r2137Packed 2137 r2137Den 2432 32 32 2 2 r2137S2432N32 r2137S2464N32
private theorem r2137S2496N64 : Budget r2137Packed 2137 r2137Den 2496 64 4 := @join r2137Packed 2137 r2137Den 2496 32 32 2 2 r2137S2496N32 r2137S2528N32
private theorem r2137S2560N64 : Budget r2137Packed 2137 r2137Den 2560 64 4 := @join r2137Packed 2137 r2137Den 2560 32 32 2 2 r2137S2560N32 r2137S2592N32
private theorem r2137S2624N64 : Budget r2137Packed 2137 r2137Den 2624 64 4 := @join r2137Packed 2137 r2137Den 2624 32 32 2 2 r2137S2624N32 r2137S2656N32
private theorem r2137S2304N128 : Budget r2137Packed 2137 r2137Den 2304 128 8 := @join r2137Packed 2137 r2137Den 2304 64 64 4 4 r2137S2304N64 r2137S2368N64
private theorem r2137S2432N128 : Budget r2137Packed 2137 r2137Den 2432 128 8 := @join r2137Packed 2137 r2137Den 2432 64 64 4 4 r2137S2432N64 r2137S2496N64
private theorem r2137S2560N128 : Budget r2137Packed 2137 r2137Den 2560 128 8 := @join r2137Packed 2137 r2137Den 2560 64 64 4 4 r2137S2560N64 r2137S2624N64
private theorem r2137S2304N256 : Budget r2137Packed 2137 r2137Den 2304 256 16 := @join r2137Packed 2137 r2137Den 2304 128 128 8 8 r2137S2304N128 r2137S2432N128
private theorem r2137S2560N148 : Budget r2137Packed 2137 r2137Den 2560 148 9 := @join r2137Packed 2137 r2137Den 2560 128 20 8 1 r2137S2560N128 r2137S2688N20
private theorem r2137S2304N404 : Budget r2137Packed 2137 r2137Den 2304 404 25 := @join r2137Packed 2137 r2137Den 2304 256 148 16 9 r2137S2304N256 r2137S2560N148
theorem r2137Part3 : Budget r2137Packed 2137 r2137Den 2304 404 25 := r2137S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
