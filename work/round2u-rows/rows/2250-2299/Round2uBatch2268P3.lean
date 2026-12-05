import Round2uBatch2268Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2268G144 : Budget r2268Packed 2268 r2268Den 2304 16 4 := by decide +kernel
private theorem r2268G145 : Budget r2268Packed 2268 r2268Den 2320 16 3 := by decide +kernel
private theorem r2268G146 : Budget r2268Packed 2268 r2268Den 2336 16 2 := by decide +kernel
private theorem r2268G147 : Budget r2268Packed 2268 r2268Den 2352 16 2 := by decide +kernel
private theorem r2268G148 : Budget r2268Packed 2268 r2268Den 2368 16 2 := by decide +kernel
private theorem r2268G149 : Budget r2268Packed 2268 r2268Den 2384 16 1 := by decide +kernel
private theorem r2268G150 : Budget r2268Packed 2268 r2268Den 2400 16 1 := by decide +kernel
private theorem r2268G151 : Budget r2268Packed 2268 r2268Den 2416 16 1 := by decide +kernel
private theorem r2268G152 : Budget r2268Packed 2268 r2268Den 2432 16 1 := by decide +kernel
private theorem r2268G153 : Budget r2268Packed 2268 r2268Den 2448 16 1 := by decide +kernel
private theorem r2268G154 : Budget r2268Packed 2268 r2268Den 2464 16 1 := by decide +kernel
private theorem r2268G155 : Budget r2268Packed 2268 r2268Den 2480 16 1 := by decide +kernel
private theorem r2268G156 : Budget r2268Packed 2268 r2268Den 2496 16 1 := by decide +kernel
private theorem r2268G157 : Budget r2268Packed 2268 r2268Den 2512 16 1 := by decide +kernel
private theorem r2268G158 : Budget r2268Packed 2268 r2268Den 2528 16 1 := by decide +kernel
private theorem r2268G159 : Budget r2268Packed 2268 r2268Den 2544 16 1 := by decide +kernel
private theorem r2268G160 : Budget r2268Packed 2268 r2268Den 2560 16 1 := by decide +kernel
private theorem r2268G161 : Budget r2268Packed 2268 r2268Den 2576 16 1 := by decide +kernel
private theorem r2268G162 : Budget r2268Packed 2268 r2268Den 2592 16 1 := by decide +kernel
private theorem r2268G163 : Budget r2268Packed 2268 r2268Den 2608 16 2 := by decide +kernel
private theorem r2268G164 : Budget r2268Packed 2268 r2268Den 2624 16 2 := by decide +kernel
private theorem r2268G165 : Budget r2268Packed 2268 r2268Den 2640 16 2 := by decide +kernel
private theorem r2268G166 : Budget r2268Packed 2268 r2268Den 2656 16 3 := by decide +kernel
private theorem r2268G167 : Budget r2268Packed 2268 r2268Den 2672 16 3 := by decide +kernel
private theorem r2268G168 : Budget r2268Packed 2268 r2268Den 2688 16 1 := by decide +kernel
private theorem r2268G169 : Budget r2268Packed 2268 r2268Den 2704 4 0 := by decide +kernel
private theorem r2268S2304N32 : Budget r2268Packed 2268 r2268Den 2304 32 7 := @join r2268Packed 2268 r2268Den 2304 16 16 4 3 r2268G144 r2268G145
private theorem r2268S2336N32 : Budget r2268Packed 2268 r2268Den 2336 32 4 := @join r2268Packed 2268 r2268Den 2336 16 16 2 2 r2268G146 r2268G147
private theorem r2268S2368N32 : Budget r2268Packed 2268 r2268Den 2368 32 3 := @join r2268Packed 2268 r2268Den 2368 16 16 2 1 r2268G148 r2268G149
private theorem r2268S2400N32 : Budget r2268Packed 2268 r2268Den 2400 32 2 := @join r2268Packed 2268 r2268Den 2400 16 16 1 1 r2268G150 r2268G151
private theorem r2268S2432N32 : Budget r2268Packed 2268 r2268Den 2432 32 2 := @join r2268Packed 2268 r2268Den 2432 16 16 1 1 r2268G152 r2268G153
private theorem r2268S2464N32 : Budget r2268Packed 2268 r2268Den 2464 32 2 := @join r2268Packed 2268 r2268Den 2464 16 16 1 1 r2268G154 r2268G155
private theorem r2268S2496N32 : Budget r2268Packed 2268 r2268Den 2496 32 2 := @join r2268Packed 2268 r2268Den 2496 16 16 1 1 r2268G156 r2268G157
private theorem r2268S2528N32 : Budget r2268Packed 2268 r2268Den 2528 32 2 := @join r2268Packed 2268 r2268Den 2528 16 16 1 1 r2268G158 r2268G159
private theorem r2268S2560N32 : Budget r2268Packed 2268 r2268Den 2560 32 2 := @join r2268Packed 2268 r2268Den 2560 16 16 1 1 r2268G160 r2268G161
private theorem r2268S2592N32 : Budget r2268Packed 2268 r2268Den 2592 32 3 := @join r2268Packed 2268 r2268Den 2592 16 16 1 2 r2268G162 r2268G163
private theorem r2268S2624N32 : Budget r2268Packed 2268 r2268Den 2624 32 4 := @join r2268Packed 2268 r2268Den 2624 16 16 2 2 r2268G164 r2268G165
private theorem r2268S2656N32 : Budget r2268Packed 2268 r2268Den 2656 32 6 := @join r2268Packed 2268 r2268Den 2656 16 16 3 3 r2268G166 r2268G167
private theorem r2268S2688N20 : Budget r2268Packed 2268 r2268Den 2688 20 1 := @join r2268Packed 2268 r2268Den 2688 16 4 1 0 r2268G168 r2268G169
private theorem r2268S2304N64 : Budget r2268Packed 2268 r2268Den 2304 64 11 := @join r2268Packed 2268 r2268Den 2304 32 32 7 4 r2268S2304N32 r2268S2336N32
private theorem r2268S2368N64 : Budget r2268Packed 2268 r2268Den 2368 64 5 := @join r2268Packed 2268 r2268Den 2368 32 32 3 2 r2268S2368N32 r2268S2400N32
private theorem r2268S2432N64 : Budget r2268Packed 2268 r2268Den 2432 64 4 := @join r2268Packed 2268 r2268Den 2432 32 32 2 2 r2268S2432N32 r2268S2464N32
private theorem r2268S2496N64 : Budget r2268Packed 2268 r2268Den 2496 64 4 := @join r2268Packed 2268 r2268Den 2496 32 32 2 2 r2268S2496N32 r2268S2528N32
private theorem r2268S2560N64 : Budget r2268Packed 2268 r2268Den 2560 64 5 := @join r2268Packed 2268 r2268Den 2560 32 32 2 3 r2268S2560N32 r2268S2592N32
private theorem r2268S2624N64 : Budget r2268Packed 2268 r2268Den 2624 64 10 := @join r2268Packed 2268 r2268Den 2624 32 32 4 6 r2268S2624N32 r2268S2656N32
private theorem r2268S2304N128 : Budget r2268Packed 2268 r2268Den 2304 128 16 := @join r2268Packed 2268 r2268Den 2304 64 64 11 5 r2268S2304N64 r2268S2368N64
private theorem r2268S2432N128 : Budget r2268Packed 2268 r2268Den 2432 128 8 := @join r2268Packed 2268 r2268Den 2432 64 64 4 4 r2268S2432N64 r2268S2496N64
private theorem r2268S2560N128 : Budget r2268Packed 2268 r2268Den 2560 128 15 := @join r2268Packed 2268 r2268Den 2560 64 64 5 10 r2268S2560N64 r2268S2624N64
private theorem r2268S2304N256 : Budget r2268Packed 2268 r2268Den 2304 256 24 := @join r2268Packed 2268 r2268Den 2304 128 128 16 8 r2268S2304N128 r2268S2432N128
private theorem r2268S2560N148 : Budget r2268Packed 2268 r2268Den 2560 148 16 := @join r2268Packed 2268 r2268Den 2560 128 20 15 1 r2268S2560N128 r2268S2688N20
private theorem r2268S2304N404 : Budget r2268Packed 2268 r2268Den 2304 404 40 := @join r2268Packed 2268 r2268Den 2304 256 148 24 16 r2268S2304N256 r2268S2560N148
theorem r2268Part3 : Budget r2268Packed 2268 r2268Den 2304 404 40 := r2268S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
