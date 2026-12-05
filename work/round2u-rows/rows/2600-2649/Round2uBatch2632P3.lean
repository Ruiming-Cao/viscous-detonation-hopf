import Round2uBatch2632Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2632G144 : Budget r2632Packed 2632 r2632Den 2304 16 1 := by decide +kernel
private theorem r2632G145 : Budget r2632Packed 2632 r2632Den 2320 16 1 := by decide +kernel
private theorem r2632G146 : Budget r2632Packed 2632 r2632Den 2336 16 1 := by decide +kernel
private theorem r2632G147 : Budget r2632Packed 2632 r2632Den 2352 16 1 := by decide +kernel
private theorem r2632G148 : Budget r2632Packed 2632 r2632Den 2368 16 1 := by decide +kernel
private theorem r2632G149 : Budget r2632Packed 2632 r2632Den 2384 16 15 := by decide +kernel
private theorem r2632G150 : Budget r2632Packed 2632 r2632Den 2400 16 11 := by decide +kernel
private theorem r2632G151 : Budget r2632Packed 2632 r2632Den 2416 16 10 := by decide +kernel
private theorem r2632G152 : Budget r2632Packed 2632 r2632Den 2432 16 6 := by decide +kernel
private theorem r2632G153 : Budget r2632Packed 2632 r2632Den 2448 16 8 := by decide +kernel
private theorem r2632G154 : Budget r2632Packed 2632 r2632Den 2464 16 8 := by decide +kernel
private theorem r2632G155 : Budget r2632Packed 2632 r2632Den 2480 16 5 := by decide +kernel
private theorem r2632G156 : Budget r2632Packed 2632 r2632Den 2496 16 5 := by decide +kernel
private theorem r2632G157 : Budget r2632Packed 2632 r2632Den 2512 16 13 := by decide +kernel
private theorem r2632G158 : Budget r2632Packed 2632 r2632Den 2528 16 4 := by decide +kernel
private theorem r2632G159 : Budget r2632Packed 2632 r2632Den 2544 16 12 := by decide +kernel
private theorem r2632G160 : Budget r2632Packed 2632 r2632Den 2560 16 13 := by decide +kernel
private theorem r2632G161 : Budget r2632Packed 2632 r2632Den 2576 16 19 := by decide +kernel
private theorem r2632G162 : Budget r2632Packed 2632 r2632Den 2592 16 24 := by decide +kernel
private theorem r2632G163 : Budget r2632Packed 2632 r2632Den 2608 16 37 := by decide +kernel
private theorem r2632G164 : Budget r2632Packed 2632 r2632Den 2624 16 30 := by decide +kernel
private theorem r2632G165 : Budget r2632Packed 2632 r2632Den 2640 16 72 := by decide +kernel
private theorem r2632G166 : Budget r2632Packed 2632 r2632Den 2656 16 59 := by decide +kernel
private theorem r2632G167 : Budget r2632Packed 2632 r2632Den 2672 16 37 := by decide +kernel
private theorem r2632G168 : Budget r2632Packed 2632 r2632Den 2688 16 2 := by decide +kernel
private theorem r2632G169 : Budget r2632Packed 2632 r2632Den 2704 4 0 := by decide +kernel
private theorem r2632S2304N32 : Budget r2632Packed 2632 r2632Den 2304 32 2 := @join r2632Packed 2632 r2632Den 2304 16 16 1 1 r2632G144 r2632G145
private theorem r2632S2336N32 : Budget r2632Packed 2632 r2632Den 2336 32 2 := @join r2632Packed 2632 r2632Den 2336 16 16 1 1 r2632G146 r2632G147
private theorem r2632S2368N32 : Budget r2632Packed 2632 r2632Den 2368 32 16 := @join r2632Packed 2632 r2632Den 2368 16 16 1 15 r2632G148 r2632G149
private theorem r2632S2400N32 : Budget r2632Packed 2632 r2632Den 2400 32 21 := @join r2632Packed 2632 r2632Den 2400 16 16 11 10 r2632G150 r2632G151
private theorem r2632S2432N32 : Budget r2632Packed 2632 r2632Den 2432 32 14 := @join r2632Packed 2632 r2632Den 2432 16 16 6 8 r2632G152 r2632G153
private theorem r2632S2464N32 : Budget r2632Packed 2632 r2632Den 2464 32 13 := @join r2632Packed 2632 r2632Den 2464 16 16 8 5 r2632G154 r2632G155
private theorem r2632S2496N32 : Budget r2632Packed 2632 r2632Den 2496 32 18 := @join r2632Packed 2632 r2632Den 2496 16 16 5 13 r2632G156 r2632G157
private theorem r2632S2528N32 : Budget r2632Packed 2632 r2632Den 2528 32 16 := @join r2632Packed 2632 r2632Den 2528 16 16 4 12 r2632G158 r2632G159
private theorem r2632S2560N32 : Budget r2632Packed 2632 r2632Den 2560 32 32 := @join r2632Packed 2632 r2632Den 2560 16 16 13 19 r2632G160 r2632G161
private theorem r2632S2592N32 : Budget r2632Packed 2632 r2632Den 2592 32 61 := @join r2632Packed 2632 r2632Den 2592 16 16 24 37 r2632G162 r2632G163
private theorem r2632S2624N32 : Budget r2632Packed 2632 r2632Den 2624 32 102 := @join r2632Packed 2632 r2632Den 2624 16 16 30 72 r2632G164 r2632G165
private theorem r2632S2656N32 : Budget r2632Packed 2632 r2632Den 2656 32 96 := @join r2632Packed 2632 r2632Den 2656 16 16 59 37 r2632G166 r2632G167
private theorem r2632S2688N20 : Budget r2632Packed 2632 r2632Den 2688 20 2 := @join r2632Packed 2632 r2632Den 2688 16 4 2 0 r2632G168 r2632G169
private theorem r2632S2304N64 : Budget r2632Packed 2632 r2632Den 2304 64 4 := @join r2632Packed 2632 r2632Den 2304 32 32 2 2 r2632S2304N32 r2632S2336N32
private theorem r2632S2368N64 : Budget r2632Packed 2632 r2632Den 2368 64 37 := @join r2632Packed 2632 r2632Den 2368 32 32 16 21 r2632S2368N32 r2632S2400N32
private theorem r2632S2432N64 : Budget r2632Packed 2632 r2632Den 2432 64 27 := @join r2632Packed 2632 r2632Den 2432 32 32 14 13 r2632S2432N32 r2632S2464N32
private theorem r2632S2496N64 : Budget r2632Packed 2632 r2632Den 2496 64 34 := @join r2632Packed 2632 r2632Den 2496 32 32 18 16 r2632S2496N32 r2632S2528N32
private theorem r2632S2560N64 : Budget r2632Packed 2632 r2632Den 2560 64 93 := @join r2632Packed 2632 r2632Den 2560 32 32 32 61 r2632S2560N32 r2632S2592N32
private theorem r2632S2624N64 : Budget r2632Packed 2632 r2632Den 2624 64 198 := @join r2632Packed 2632 r2632Den 2624 32 32 102 96 r2632S2624N32 r2632S2656N32
private theorem r2632S2304N128 : Budget r2632Packed 2632 r2632Den 2304 128 41 := @join r2632Packed 2632 r2632Den 2304 64 64 4 37 r2632S2304N64 r2632S2368N64
private theorem r2632S2432N128 : Budget r2632Packed 2632 r2632Den 2432 128 61 := @join r2632Packed 2632 r2632Den 2432 64 64 27 34 r2632S2432N64 r2632S2496N64
private theorem r2632S2560N128 : Budget r2632Packed 2632 r2632Den 2560 128 291 := @join r2632Packed 2632 r2632Den 2560 64 64 93 198 r2632S2560N64 r2632S2624N64
private theorem r2632S2304N256 : Budget r2632Packed 2632 r2632Den 2304 256 102 := @join r2632Packed 2632 r2632Den 2304 128 128 41 61 r2632S2304N128 r2632S2432N128
private theorem r2632S2560N148 : Budget r2632Packed 2632 r2632Den 2560 148 293 := @join r2632Packed 2632 r2632Den 2560 128 20 291 2 r2632S2560N128 r2632S2688N20
private theorem r2632S2304N404 : Budget r2632Packed 2632 r2632Den 2304 404 395 := @join r2632Packed 2632 r2632Den 2304 256 148 102 293 r2632S2304N256 r2632S2560N148
theorem r2632Part3 : Budget r2632Packed 2632 r2632Den 2304 404 395 := r2632S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
