import Round2uBatch0455Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0455G144 : Budget r0455Packed 455 r0455Den 2304 16 1 := by decide +kernel
private theorem r0455G145 : Budget r0455Packed 455 r0455Den 2320 16 1 := by decide +kernel
private theorem r0455G146 : Budget r0455Packed 455 r0455Den 2336 16 1 := by decide +kernel
private theorem r0455G147 : Budget r0455Packed 455 r0455Den 2352 16 1 := by decide +kernel
private theorem r0455G148 : Budget r0455Packed 455 r0455Den 2368 16 1 := by decide +kernel
private theorem r0455G149 : Budget r0455Packed 455 r0455Den 2384 16 1 := by decide +kernel
private theorem r0455G150 : Budget r0455Packed 455 r0455Den 2400 16 1 := by decide +kernel
private theorem r0455G151 : Budget r0455Packed 455 r0455Den 2416 16 1 := by decide +kernel
private theorem r0455G152 : Budget r0455Packed 455 r0455Den 2432 16 1 := by decide +kernel
private theorem r0455G153 : Budget r0455Packed 455 r0455Den 2448 16 1 := by decide +kernel
private theorem r0455G154 : Budget r0455Packed 455 r0455Den 2464 16 1 := by decide +kernel
private theorem r0455G155 : Budget r0455Packed 455 r0455Den 2480 16 1 := by decide +kernel
private theorem r0455G156 : Budget r0455Packed 455 r0455Den 2496 16 1 := by decide +kernel
private theorem r0455G157 : Budget r0455Packed 455 r0455Den 2512 16 1 := by decide +kernel
private theorem r0455G158 : Budget r0455Packed 455 r0455Den 2528 16 1 := by decide +kernel
private theorem r0455G159 : Budget r0455Packed 455 r0455Den 2544 16 1 := by decide +kernel
private theorem r0455G160 : Budget r0455Packed 455 r0455Den 2560 16 1 := by decide +kernel
private theorem r0455G161 : Budget r0455Packed 455 r0455Den 2576 16 1 := by decide +kernel
private theorem r0455G162 : Budget r0455Packed 455 r0455Den 2592 16 1 := by decide +kernel
private theorem r0455G163 : Budget r0455Packed 455 r0455Den 2608 16 1 := by decide +kernel
private theorem r0455G164 : Budget r0455Packed 455 r0455Den 2624 16 1 := by decide +kernel
private theorem r0455G165 : Budget r0455Packed 455 r0455Den 2640 16 1 := by decide +kernel
private theorem r0455G166 : Budget r0455Packed 455 r0455Den 2656 16 1 := by decide +kernel
private theorem r0455G167 : Budget r0455Packed 455 r0455Den 2672 16 1 := by decide +kernel
private theorem r0455G168 : Budget r0455Packed 455 r0455Den 2688 16 1 := by decide +kernel
private theorem r0455G169 : Budget r0455Packed 455 r0455Den 2704 4 0 := by decide +kernel
private theorem r0455S2304N32 : Budget r0455Packed 455 r0455Den 2304 32 2 := @join r0455Packed 455 r0455Den 2304 16 16 1 1 r0455G144 r0455G145
private theorem r0455S2336N32 : Budget r0455Packed 455 r0455Den 2336 32 2 := @join r0455Packed 455 r0455Den 2336 16 16 1 1 r0455G146 r0455G147
private theorem r0455S2368N32 : Budget r0455Packed 455 r0455Den 2368 32 2 := @join r0455Packed 455 r0455Den 2368 16 16 1 1 r0455G148 r0455G149
private theorem r0455S2400N32 : Budget r0455Packed 455 r0455Den 2400 32 2 := @join r0455Packed 455 r0455Den 2400 16 16 1 1 r0455G150 r0455G151
private theorem r0455S2432N32 : Budget r0455Packed 455 r0455Den 2432 32 2 := @join r0455Packed 455 r0455Den 2432 16 16 1 1 r0455G152 r0455G153
private theorem r0455S2464N32 : Budget r0455Packed 455 r0455Den 2464 32 2 := @join r0455Packed 455 r0455Den 2464 16 16 1 1 r0455G154 r0455G155
private theorem r0455S2496N32 : Budget r0455Packed 455 r0455Den 2496 32 2 := @join r0455Packed 455 r0455Den 2496 16 16 1 1 r0455G156 r0455G157
private theorem r0455S2528N32 : Budget r0455Packed 455 r0455Den 2528 32 2 := @join r0455Packed 455 r0455Den 2528 16 16 1 1 r0455G158 r0455G159
private theorem r0455S2560N32 : Budget r0455Packed 455 r0455Den 2560 32 2 := @join r0455Packed 455 r0455Den 2560 16 16 1 1 r0455G160 r0455G161
private theorem r0455S2592N32 : Budget r0455Packed 455 r0455Den 2592 32 2 := @join r0455Packed 455 r0455Den 2592 16 16 1 1 r0455G162 r0455G163
private theorem r0455S2624N32 : Budget r0455Packed 455 r0455Den 2624 32 2 := @join r0455Packed 455 r0455Den 2624 16 16 1 1 r0455G164 r0455G165
private theorem r0455S2656N32 : Budget r0455Packed 455 r0455Den 2656 32 2 := @join r0455Packed 455 r0455Den 2656 16 16 1 1 r0455G166 r0455G167
private theorem r0455S2688N20 : Budget r0455Packed 455 r0455Den 2688 20 1 := @join r0455Packed 455 r0455Den 2688 16 4 1 0 r0455G168 r0455G169
private theorem r0455S2304N64 : Budget r0455Packed 455 r0455Den 2304 64 4 := @join r0455Packed 455 r0455Den 2304 32 32 2 2 r0455S2304N32 r0455S2336N32
private theorem r0455S2368N64 : Budget r0455Packed 455 r0455Den 2368 64 4 := @join r0455Packed 455 r0455Den 2368 32 32 2 2 r0455S2368N32 r0455S2400N32
private theorem r0455S2432N64 : Budget r0455Packed 455 r0455Den 2432 64 4 := @join r0455Packed 455 r0455Den 2432 32 32 2 2 r0455S2432N32 r0455S2464N32
private theorem r0455S2496N64 : Budget r0455Packed 455 r0455Den 2496 64 4 := @join r0455Packed 455 r0455Den 2496 32 32 2 2 r0455S2496N32 r0455S2528N32
private theorem r0455S2560N64 : Budget r0455Packed 455 r0455Den 2560 64 4 := @join r0455Packed 455 r0455Den 2560 32 32 2 2 r0455S2560N32 r0455S2592N32
private theorem r0455S2624N64 : Budget r0455Packed 455 r0455Den 2624 64 4 := @join r0455Packed 455 r0455Den 2624 32 32 2 2 r0455S2624N32 r0455S2656N32
private theorem r0455S2304N128 : Budget r0455Packed 455 r0455Den 2304 128 8 := @join r0455Packed 455 r0455Den 2304 64 64 4 4 r0455S2304N64 r0455S2368N64
private theorem r0455S2432N128 : Budget r0455Packed 455 r0455Den 2432 128 8 := @join r0455Packed 455 r0455Den 2432 64 64 4 4 r0455S2432N64 r0455S2496N64
private theorem r0455S2560N128 : Budget r0455Packed 455 r0455Den 2560 128 8 := @join r0455Packed 455 r0455Den 2560 64 64 4 4 r0455S2560N64 r0455S2624N64
private theorem r0455S2304N256 : Budget r0455Packed 455 r0455Den 2304 256 16 := @join r0455Packed 455 r0455Den 2304 128 128 8 8 r0455S2304N128 r0455S2432N128
private theorem r0455S2560N148 : Budget r0455Packed 455 r0455Den 2560 148 9 := @join r0455Packed 455 r0455Den 2560 128 20 8 1 r0455S2560N128 r0455S2688N20
private theorem r0455S2304N404 : Budget r0455Packed 455 r0455Den 2304 404 25 := @join r0455Packed 455 r0455Den 2304 256 148 16 9 r0455S2304N256 r0455S2560N148
theorem r0455Part3 : Budget r0455Packed 455 r0455Den 2304 404 25 := r0455S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
