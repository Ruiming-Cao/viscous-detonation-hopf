import Round2uBatch2308Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2308G144 : Budget r2308Packed 2308 r2308Den 2304 16 8 := by decide +kernel
private theorem r2308G145 : Budget r2308Packed 2308 r2308Den 2320 16 10 := by decide +kernel
private theorem r2308G146 : Budget r2308Packed 2308 r2308Den 2336 16 5 := by decide +kernel
private theorem r2308G147 : Budget r2308Packed 2308 r2308Den 2352 16 4 := by decide +kernel
private theorem r2308G148 : Budget r2308Packed 2308 r2308Den 2368 16 2 := by decide +kernel
private theorem r2308G149 : Budget r2308Packed 2308 r2308Den 2384 16 3 := by decide +kernel
private theorem r2308G150 : Budget r2308Packed 2308 r2308Den 2400 16 2 := by decide +kernel
private theorem r2308G151 : Budget r2308Packed 2308 r2308Den 2416 16 2 := by decide +kernel
private theorem r2308G152 : Budget r2308Packed 2308 r2308Den 2432 16 1 := by decide +kernel
private theorem r2308G153 : Budget r2308Packed 2308 r2308Den 2448 16 1 := by decide +kernel
private theorem r2308G154 : Budget r2308Packed 2308 r2308Den 2464 16 1 := by decide +kernel
private theorem r2308G155 : Budget r2308Packed 2308 r2308Den 2480 16 1 := by decide +kernel
private theorem r2308G156 : Budget r2308Packed 2308 r2308Den 2496 16 2 := by decide +kernel
private theorem r2308G157 : Budget r2308Packed 2308 r2308Den 2512 16 1 := by decide +kernel
private theorem r2308G158 : Budget r2308Packed 2308 r2308Den 2528 16 1 := by decide +kernel
private theorem r2308G159 : Budget r2308Packed 2308 r2308Den 2544 16 2 := by decide +kernel
private theorem r2308G160 : Budget r2308Packed 2308 r2308Den 2560 16 2 := by decide +kernel
private theorem r2308G161 : Budget r2308Packed 2308 r2308Den 2576 16 2 := by decide +kernel
private theorem r2308G162 : Budget r2308Packed 2308 r2308Den 2592 16 4 := by decide +kernel
private theorem r2308G163 : Budget r2308Packed 2308 r2308Den 2608 16 4 := by decide +kernel
private theorem r2308G164 : Budget r2308Packed 2308 r2308Den 2624 16 4 := by decide +kernel
private theorem r2308G165 : Budget r2308Packed 2308 r2308Den 2640 16 8 := by decide +kernel
private theorem r2308G166 : Budget r2308Packed 2308 r2308Den 2656 16 10 := by decide +kernel
private theorem r2308G167 : Budget r2308Packed 2308 r2308Den 2672 16 8 := by decide +kernel
private theorem r2308G168 : Budget r2308Packed 2308 r2308Den 2688 16 1 := by decide +kernel
private theorem r2308G169 : Budget r2308Packed 2308 r2308Den 2704 4 0 := by decide +kernel
private theorem r2308S2304N32 : Budget r2308Packed 2308 r2308Den 2304 32 18 := @join r2308Packed 2308 r2308Den 2304 16 16 8 10 r2308G144 r2308G145
private theorem r2308S2336N32 : Budget r2308Packed 2308 r2308Den 2336 32 9 := @join r2308Packed 2308 r2308Den 2336 16 16 5 4 r2308G146 r2308G147
private theorem r2308S2368N32 : Budget r2308Packed 2308 r2308Den 2368 32 5 := @join r2308Packed 2308 r2308Den 2368 16 16 2 3 r2308G148 r2308G149
private theorem r2308S2400N32 : Budget r2308Packed 2308 r2308Den 2400 32 4 := @join r2308Packed 2308 r2308Den 2400 16 16 2 2 r2308G150 r2308G151
private theorem r2308S2432N32 : Budget r2308Packed 2308 r2308Den 2432 32 2 := @join r2308Packed 2308 r2308Den 2432 16 16 1 1 r2308G152 r2308G153
private theorem r2308S2464N32 : Budget r2308Packed 2308 r2308Den 2464 32 2 := @join r2308Packed 2308 r2308Den 2464 16 16 1 1 r2308G154 r2308G155
private theorem r2308S2496N32 : Budget r2308Packed 2308 r2308Den 2496 32 3 := @join r2308Packed 2308 r2308Den 2496 16 16 2 1 r2308G156 r2308G157
private theorem r2308S2528N32 : Budget r2308Packed 2308 r2308Den 2528 32 3 := @join r2308Packed 2308 r2308Den 2528 16 16 1 2 r2308G158 r2308G159
private theorem r2308S2560N32 : Budget r2308Packed 2308 r2308Den 2560 32 4 := @join r2308Packed 2308 r2308Den 2560 16 16 2 2 r2308G160 r2308G161
private theorem r2308S2592N32 : Budget r2308Packed 2308 r2308Den 2592 32 8 := @join r2308Packed 2308 r2308Den 2592 16 16 4 4 r2308G162 r2308G163
private theorem r2308S2624N32 : Budget r2308Packed 2308 r2308Den 2624 32 12 := @join r2308Packed 2308 r2308Den 2624 16 16 4 8 r2308G164 r2308G165
private theorem r2308S2656N32 : Budget r2308Packed 2308 r2308Den 2656 32 18 := @join r2308Packed 2308 r2308Den 2656 16 16 10 8 r2308G166 r2308G167
private theorem r2308S2688N20 : Budget r2308Packed 2308 r2308Den 2688 20 1 := @join r2308Packed 2308 r2308Den 2688 16 4 1 0 r2308G168 r2308G169
private theorem r2308S2304N64 : Budget r2308Packed 2308 r2308Den 2304 64 27 := @join r2308Packed 2308 r2308Den 2304 32 32 18 9 r2308S2304N32 r2308S2336N32
private theorem r2308S2368N64 : Budget r2308Packed 2308 r2308Den 2368 64 9 := @join r2308Packed 2308 r2308Den 2368 32 32 5 4 r2308S2368N32 r2308S2400N32
private theorem r2308S2432N64 : Budget r2308Packed 2308 r2308Den 2432 64 4 := @join r2308Packed 2308 r2308Den 2432 32 32 2 2 r2308S2432N32 r2308S2464N32
private theorem r2308S2496N64 : Budget r2308Packed 2308 r2308Den 2496 64 6 := @join r2308Packed 2308 r2308Den 2496 32 32 3 3 r2308S2496N32 r2308S2528N32
private theorem r2308S2560N64 : Budget r2308Packed 2308 r2308Den 2560 64 12 := @join r2308Packed 2308 r2308Den 2560 32 32 4 8 r2308S2560N32 r2308S2592N32
private theorem r2308S2624N64 : Budget r2308Packed 2308 r2308Den 2624 64 30 := @join r2308Packed 2308 r2308Den 2624 32 32 12 18 r2308S2624N32 r2308S2656N32
private theorem r2308S2304N128 : Budget r2308Packed 2308 r2308Den 2304 128 36 := @join r2308Packed 2308 r2308Den 2304 64 64 27 9 r2308S2304N64 r2308S2368N64
private theorem r2308S2432N128 : Budget r2308Packed 2308 r2308Den 2432 128 10 := @join r2308Packed 2308 r2308Den 2432 64 64 4 6 r2308S2432N64 r2308S2496N64
private theorem r2308S2560N128 : Budget r2308Packed 2308 r2308Den 2560 128 42 := @join r2308Packed 2308 r2308Den 2560 64 64 12 30 r2308S2560N64 r2308S2624N64
private theorem r2308S2304N256 : Budget r2308Packed 2308 r2308Den 2304 256 46 := @join r2308Packed 2308 r2308Den 2304 128 128 36 10 r2308S2304N128 r2308S2432N128
private theorem r2308S2560N148 : Budget r2308Packed 2308 r2308Den 2560 148 43 := @join r2308Packed 2308 r2308Den 2560 128 20 42 1 r2308S2560N128 r2308S2688N20
private theorem r2308S2304N404 : Budget r2308Packed 2308 r2308Den 2304 404 89 := @join r2308Packed 2308 r2308Den 2304 256 148 46 43 r2308S2304N256 r2308S2560N148
theorem r2308Part3 : Budget r2308Packed 2308 r2308Den 2304 404 89 := r2308S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
