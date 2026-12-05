import Round2uBatch2259Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2259G144 : Budget r2259Packed 2259 r2259Den 2304 16 4 := by decide +kernel
private theorem r2259G145 : Budget r2259Packed 2259 r2259Den 2320 16 4 := by decide +kernel
private theorem r2259G146 : Budget r2259Packed 2259 r2259Den 2336 16 2 := by decide +kernel
private theorem r2259G147 : Budget r2259Packed 2259 r2259Den 2352 16 1 := by decide +kernel
private theorem r2259G148 : Budget r2259Packed 2259 r2259Den 2368 16 2 := by decide +kernel
private theorem r2259G149 : Budget r2259Packed 2259 r2259Den 2384 16 1 := by decide +kernel
private theorem r2259G150 : Budget r2259Packed 2259 r2259Den 2400 16 1 := by decide +kernel
private theorem r2259G151 : Budget r2259Packed 2259 r2259Den 2416 16 1 := by decide +kernel
private theorem r2259G152 : Budget r2259Packed 2259 r2259Den 2432 16 1 := by decide +kernel
private theorem r2259G153 : Budget r2259Packed 2259 r2259Den 2448 16 1 := by decide +kernel
private theorem r2259G154 : Budget r2259Packed 2259 r2259Den 2464 16 1 := by decide +kernel
private theorem r2259G155 : Budget r2259Packed 2259 r2259Den 2480 16 1 := by decide +kernel
private theorem r2259G156 : Budget r2259Packed 2259 r2259Den 2496 16 1 := by decide +kernel
private theorem r2259G157 : Budget r2259Packed 2259 r2259Den 2512 16 1 := by decide +kernel
private theorem r2259G158 : Budget r2259Packed 2259 r2259Den 2528 16 1 := by decide +kernel
private theorem r2259G159 : Budget r2259Packed 2259 r2259Den 2544 16 1 := by decide +kernel
private theorem r2259G160 : Budget r2259Packed 2259 r2259Den 2560 16 1 := by decide +kernel
private theorem r2259G161 : Budget r2259Packed 2259 r2259Den 2576 16 1 := by decide +kernel
private theorem r2259G162 : Budget r2259Packed 2259 r2259Den 2592 16 1 := by decide +kernel
private theorem r2259G163 : Budget r2259Packed 2259 r2259Den 2608 16 2 := by decide +kernel
private theorem r2259G164 : Budget r2259Packed 2259 r2259Den 2624 16 2 := by decide +kernel
private theorem r2259G165 : Budget r2259Packed 2259 r2259Den 2640 16 3 := by decide +kernel
private theorem r2259G166 : Budget r2259Packed 2259 r2259Den 2656 16 3 := by decide +kernel
private theorem r2259G167 : Budget r2259Packed 2259 r2259Den 2672 16 4 := by decide +kernel
private theorem r2259G168 : Budget r2259Packed 2259 r2259Den 2688 16 1 := by decide +kernel
private theorem r2259G169 : Budget r2259Packed 2259 r2259Den 2704 4 0 := by decide +kernel
private theorem r2259S2304N32 : Budget r2259Packed 2259 r2259Den 2304 32 8 := @join r2259Packed 2259 r2259Den 2304 16 16 4 4 r2259G144 r2259G145
private theorem r2259S2336N32 : Budget r2259Packed 2259 r2259Den 2336 32 3 := @join r2259Packed 2259 r2259Den 2336 16 16 2 1 r2259G146 r2259G147
private theorem r2259S2368N32 : Budget r2259Packed 2259 r2259Den 2368 32 3 := @join r2259Packed 2259 r2259Den 2368 16 16 2 1 r2259G148 r2259G149
private theorem r2259S2400N32 : Budget r2259Packed 2259 r2259Den 2400 32 2 := @join r2259Packed 2259 r2259Den 2400 16 16 1 1 r2259G150 r2259G151
private theorem r2259S2432N32 : Budget r2259Packed 2259 r2259Den 2432 32 2 := @join r2259Packed 2259 r2259Den 2432 16 16 1 1 r2259G152 r2259G153
private theorem r2259S2464N32 : Budget r2259Packed 2259 r2259Den 2464 32 2 := @join r2259Packed 2259 r2259Den 2464 16 16 1 1 r2259G154 r2259G155
private theorem r2259S2496N32 : Budget r2259Packed 2259 r2259Den 2496 32 2 := @join r2259Packed 2259 r2259Den 2496 16 16 1 1 r2259G156 r2259G157
private theorem r2259S2528N32 : Budget r2259Packed 2259 r2259Den 2528 32 2 := @join r2259Packed 2259 r2259Den 2528 16 16 1 1 r2259G158 r2259G159
private theorem r2259S2560N32 : Budget r2259Packed 2259 r2259Den 2560 32 2 := @join r2259Packed 2259 r2259Den 2560 16 16 1 1 r2259G160 r2259G161
private theorem r2259S2592N32 : Budget r2259Packed 2259 r2259Den 2592 32 3 := @join r2259Packed 2259 r2259Den 2592 16 16 1 2 r2259G162 r2259G163
private theorem r2259S2624N32 : Budget r2259Packed 2259 r2259Den 2624 32 5 := @join r2259Packed 2259 r2259Den 2624 16 16 2 3 r2259G164 r2259G165
private theorem r2259S2656N32 : Budget r2259Packed 2259 r2259Den 2656 32 7 := @join r2259Packed 2259 r2259Den 2656 16 16 3 4 r2259G166 r2259G167
private theorem r2259S2688N20 : Budget r2259Packed 2259 r2259Den 2688 20 1 := @join r2259Packed 2259 r2259Den 2688 16 4 1 0 r2259G168 r2259G169
private theorem r2259S2304N64 : Budget r2259Packed 2259 r2259Den 2304 64 11 := @join r2259Packed 2259 r2259Den 2304 32 32 8 3 r2259S2304N32 r2259S2336N32
private theorem r2259S2368N64 : Budget r2259Packed 2259 r2259Den 2368 64 5 := @join r2259Packed 2259 r2259Den 2368 32 32 3 2 r2259S2368N32 r2259S2400N32
private theorem r2259S2432N64 : Budget r2259Packed 2259 r2259Den 2432 64 4 := @join r2259Packed 2259 r2259Den 2432 32 32 2 2 r2259S2432N32 r2259S2464N32
private theorem r2259S2496N64 : Budget r2259Packed 2259 r2259Den 2496 64 4 := @join r2259Packed 2259 r2259Den 2496 32 32 2 2 r2259S2496N32 r2259S2528N32
private theorem r2259S2560N64 : Budget r2259Packed 2259 r2259Den 2560 64 5 := @join r2259Packed 2259 r2259Den 2560 32 32 2 3 r2259S2560N32 r2259S2592N32
private theorem r2259S2624N64 : Budget r2259Packed 2259 r2259Den 2624 64 12 := @join r2259Packed 2259 r2259Den 2624 32 32 5 7 r2259S2624N32 r2259S2656N32
private theorem r2259S2304N128 : Budget r2259Packed 2259 r2259Den 2304 128 16 := @join r2259Packed 2259 r2259Den 2304 64 64 11 5 r2259S2304N64 r2259S2368N64
private theorem r2259S2432N128 : Budget r2259Packed 2259 r2259Den 2432 128 8 := @join r2259Packed 2259 r2259Den 2432 64 64 4 4 r2259S2432N64 r2259S2496N64
private theorem r2259S2560N128 : Budget r2259Packed 2259 r2259Den 2560 128 17 := @join r2259Packed 2259 r2259Den 2560 64 64 5 12 r2259S2560N64 r2259S2624N64
private theorem r2259S2304N256 : Budget r2259Packed 2259 r2259Den 2304 256 24 := @join r2259Packed 2259 r2259Den 2304 128 128 16 8 r2259S2304N128 r2259S2432N128
private theorem r2259S2560N148 : Budget r2259Packed 2259 r2259Den 2560 148 18 := @join r2259Packed 2259 r2259Den 2560 128 20 17 1 r2259S2560N128 r2259S2688N20
private theorem r2259S2304N404 : Budget r2259Packed 2259 r2259Den 2304 404 42 := @join r2259Packed 2259 r2259Den 2304 256 148 24 18 r2259S2304N256 r2259S2560N148
theorem r2259Part3 : Budget r2259Packed 2259 r2259Den 2304 404 42 := r2259S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
