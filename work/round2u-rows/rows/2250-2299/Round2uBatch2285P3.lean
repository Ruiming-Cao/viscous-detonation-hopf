import Round2uBatch2285Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2285G144 : Budget r2285Packed 2285 r2285Den 2304 16 9 := by decide +kernel
private theorem r2285G145 : Budget r2285Packed 2285 r2285Den 2320 16 12 := by decide +kernel
private theorem r2285G146 : Budget r2285Packed 2285 r2285Den 2336 16 7 := by decide +kernel
private theorem r2285G147 : Budget r2285Packed 2285 r2285Den 2352 16 4 := by decide +kernel
private theorem r2285G148 : Budget r2285Packed 2285 r2285Den 2368 16 4 := by decide +kernel
private theorem r2285G149 : Budget r2285Packed 2285 r2285Den 2384 16 3 := by decide +kernel
private theorem r2285G150 : Budget r2285Packed 2285 r2285Den 2400 16 2 := by decide +kernel
private theorem r2285G151 : Budget r2285Packed 2285 r2285Den 2416 16 2 := by decide +kernel
private theorem r2285G152 : Budget r2285Packed 2285 r2285Den 2432 16 2 := by decide +kernel
private theorem r2285G153 : Budget r2285Packed 2285 r2285Den 2448 16 2 := by decide +kernel
private theorem r2285G154 : Budget r2285Packed 2285 r2285Den 2464 16 2 := by decide +kernel
private theorem r2285G155 : Budget r2285Packed 2285 r2285Den 2480 16 1 := by decide +kernel
private theorem r2285G156 : Budget r2285Packed 2285 r2285Den 2496 16 1 := by decide +kernel
private theorem r2285G157 : Budget r2285Packed 2285 r2285Den 2512 16 1 := by decide +kernel
private theorem r2285G158 : Budget r2285Packed 2285 r2285Den 2528 16 1 := by decide +kernel
private theorem r2285G159 : Budget r2285Packed 2285 r2285Den 2544 16 4 := by decide +kernel
private theorem r2285G160 : Budget r2285Packed 2285 r2285Den 2560 16 4 := by decide +kernel
private theorem r2285G161 : Budget r2285Packed 2285 r2285Den 2576 16 2 := by decide +kernel
private theorem r2285G162 : Budget r2285Packed 2285 r2285Den 2592 16 3 := by decide +kernel
private theorem r2285G163 : Budget r2285Packed 2285 r2285Den 2608 16 8 := by decide +kernel
private theorem r2285G164 : Budget r2285Packed 2285 r2285Den 2624 16 5 := by decide +kernel
private theorem r2285G165 : Budget r2285Packed 2285 r2285Den 2640 16 7 := by decide +kernel
private theorem r2285G166 : Budget r2285Packed 2285 r2285Den 2656 16 10 := by decide +kernel
private theorem r2285G167 : Budget r2285Packed 2285 r2285Den 2672 16 7 := by decide +kernel
private theorem r2285G168 : Budget r2285Packed 2285 r2285Den 2688 16 1 := by decide +kernel
private theorem r2285G169 : Budget r2285Packed 2285 r2285Den 2704 4 0 := by decide +kernel
private theorem r2285S2304N32 : Budget r2285Packed 2285 r2285Den 2304 32 21 := @join r2285Packed 2285 r2285Den 2304 16 16 9 12 r2285G144 r2285G145
private theorem r2285S2336N32 : Budget r2285Packed 2285 r2285Den 2336 32 11 := @join r2285Packed 2285 r2285Den 2336 16 16 7 4 r2285G146 r2285G147
private theorem r2285S2368N32 : Budget r2285Packed 2285 r2285Den 2368 32 7 := @join r2285Packed 2285 r2285Den 2368 16 16 4 3 r2285G148 r2285G149
private theorem r2285S2400N32 : Budget r2285Packed 2285 r2285Den 2400 32 4 := @join r2285Packed 2285 r2285Den 2400 16 16 2 2 r2285G150 r2285G151
private theorem r2285S2432N32 : Budget r2285Packed 2285 r2285Den 2432 32 4 := @join r2285Packed 2285 r2285Den 2432 16 16 2 2 r2285G152 r2285G153
private theorem r2285S2464N32 : Budget r2285Packed 2285 r2285Den 2464 32 3 := @join r2285Packed 2285 r2285Den 2464 16 16 2 1 r2285G154 r2285G155
private theorem r2285S2496N32 : Budget r2285Packed 2285 r2285Den 2496 32 2 := @join r2285Packed 2285 r2285Den 2496 16 16 1 1 r2285G156 r2285G157
private theorem r2285S2528N32 : Budget r2285Packed 2285 r2285Den 2528 32 5 := @join r2285Packed 2285 r2285Den 2528 16 16 1 4 r2285G158 r2285G159
private theorem r2285S2560N32 : Budget r2285Packed 2285 r2285Den 2560 32 6 := @join r2285Packed 2285 r2285Den 2560 16 16 4 2 r2285G160 r2285G161
private theorem r2285S2592N32 : Budget r2285Packed 2285 r2285Den 2592 32 11 := @join r2285Packed 2285 r2285Den 2592 16 16 3 8 r2285G162 r2285G163
private theorem r2285S2624N32 : Budget r2285Packed 2285 r2285Den 2624 32 12 := @join r2285Packed 2285 r2285Den 2624 16 16 5 7 r2285G164 r2285G165
private theorem r2285S2656N32 : Budget r2285Packed 2285 r2285Den 2656 32 17 := @join r2285Packed 2285 r2285Den 2656 16 16 10 7 r2285G166 r2285G167
private theorem r2285S2688N20 : Budget r2285Packed 2285 r2285Den 2688 20 1 := @join r2285Packed 2285 r2285Den 2688 16 4 1 0 r2285G168 r2285G169
private theorem r2285S2304N64 : Budget r2285Packed 2285 r2285Den 2304 64 32 := @join r2285Packed 2285 r2285Den 2304 32 32 21 11 r2285S2304N32 r2285S2336N32
private theorem r2285S2368N64 : Budget r2285Packed 2285 r2285Den 2368 64 11 := @join r2285Packed 2285 r2285Den 2368 32 32 7 4 r2285S2368N32 r2285S2400N32
private theorem r2285S2432N64 : Budget r2285Packed 2285 r2285Den 2432 64 7 := @join r2285Packed 2285 r2285Den 2432 32 32 4 3 r2285S2432N32 r2285S2464N32
private theorem r2285S2496N64 : Budget r2285Packed 2285 r2285Den 2496 64 7 := @join r2285Packed 2285 r2285Den 2496 32 32 2 5 r2285S2496N32 r2285S2528N32
private theorem r2285S2560N64 : Budget r2285Packed 2285 r2285Den 2560 64 17 := @join r2285Packed 2285 r2285Den 2560 32 32 6 11 r2285S2560N32 r2285S2592N32
private theorem r2285S2624N64 : Budget r2285Packed 2285 r2285Den 2624 64 29 := @join r2285Packed 2285 r2285Den 2624 32 32 12 17 r2285S2624N32 r2285S2656N32
private theorem r2285S2304N128 : Budget r2285Packed 2285 r2285Den 2304 128 43 := @join r2285Packed 2285 r2285Den 2304 64 64 32 11 r2285S2304N64 r2285S2368N64
private theorem r2285S2432N128 : Budget r2285Packed 2285 r2285Den 2432 128 14 := @join r2285Packed 2285 r2285Den 2432 64 64 7 7 r2285S2432N64 r2285S2496N64
private theorem r2285S2560N128 : Budget r2285Packed 2285 r2285Den 2560 128 46 := @join r2285Packed 2285 r2285Den 2560 64 64 17 29 r2285S2560N64 r2285S2624N64
private theorem r2285S2304N256 : Budget r2285Packed 2285 r2285Den 2304 256 57 := @join r2285Packed 2285 r2285Den 2304 128 128 43 14 r2285S2304N128 r2285S2432N128
private theorem r2285S2560N148 : Budget r2285Packed 2285 r2285Den 2560 148 47 := @join r2285Packed 2285 r2285Den 2560 128 20 46 1 r2285S2560N128 r2285S2688N20
private theorem r2285S2304N404 : Budget r2285Packed 2285 r2285Den 2304 404 104 := @join r2285Packed 2285 r2285Den 2304 256 148 57 47 r2285S2304N256 r2285S2560N148
theorem r2285Part3 : Budget r2285Packed 2285 r2285Den 2304 404 104 := r2285S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
