import Round2uBatch2548Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2548G144 : Budget r2548Packed 2548 r2548Den 2304 16 1 := by decide +kernel
private theorem r2548G145 : Budget r2548Packed 2548 r2548Den 2320 16 1 := by decide +kernel
private theorem r2548G146 : Budget r2548Packed 2548 r2548Den 2336 16 1 := by decide +kernel
private theorem r2548G147 : Budget r2548Packed 2548 r2548Den 2352 16 1 := by decide +kernel
private theorem r2548G148 : Budget r2548Packed 2548 r2548Den 2368 16 1 := by decide +kernel
private theorem r2548G149 : Budget r2548Packed 2548 r2548Den 2384 16 51 := by decide +kernel
private theorem r2548G150 : Budget r2548Packed 2548 r2548Den 2400 16 24 := by decide +kernel
private theorem r2548G151 : Budget r2548Packed 2548 r2548Den 2416 16 16 := by decide +kernel
private theorem r2548G152 : Budget r2548Packed 2548 r2548Den 2432 16 19 := by decide +kernel
private theorem r2548G153 : Budget r2548Packed 2548 r2548Den 2448 16 11 := by decide +kernel
private theorem r2548G154 : Budget r2548Packed 2548 r2548Den 2464 16 13 := by decide +kernel
private theorem r2548G155 : Budget r2548Packed 2548 r2548Den 2480 16 12 := by decide +kernel
private theorem r2548G156 : Budget r2548Packed 2548 r2548Den 2496 16 20 := by decide +kernel
private theorem r2548G157 : Budget r2548Packed 2548 r2548Den 2512 16 13 := by decide +kernel
private theorem r2548G158 : Budget r2548Packed 2548 r2548Den 2528 16 17 := by decide +kernel
private theorem r2548G159 : Budget r2548Packed 2548 r2548Den 2544 16 21 := by decide +kernel
private theorem r2548G160 : Budget r2548Packed 2548 r2548Den 2560 16 41 := by decide +kernel
private theorem r2548G161 : Budget r2548Packed 2548 r2548Den 2576 16 30 := by decide +kernel
private theorem r2548G162 : Budget r2548Packed 2548 r2548Den 2592 16 61 := by decide +kernel
private theorem r2548G163 : Budget r2548Packed 2548 r2548Den 2608 16 30 := by decide +kernel
private theorem r2548G164 : Budget r2548Packed 2548 r2548Den 2624 16 133 := by decide +kernel
private theorem r2548G165 : Budget r2548Packed 2548 r2548Den 2640 16 126 := by decide +kernel
private theorem r2548G166 : Budget r2548Packed 2548 r2548Den 2656 16 111 := by decide +kernel
private theorem r2548G167 : Budget r2548Packed 2548 r2548Den 2672 16 95 := by decide +kernel
private theorem r2548G168 : Budget r2548Packed 2548 r2548Den 2688 16 3 := by decide +kernel
private theorem r2548G169 : Budget r2548Packed 2548 r2548Den 2704 4 0 := by decide +kernel
private theorem r2548S2304N32 : Budget r2548Packed 2548 r2548Den 2304 32 2 := @join r2548Packed 2548 r2548Den 2304 16 16 1 1 r2548G144 r2548G145
private theorem r2548S2336N32 : Budget r2548Packed 2548 r2548Den 2336 32 2 := @join r2548Packed 2548 r2548Den 2336 16 16 1 1 r2548G146 r2548G147
private theorem r2548S2368N32 : Budget r2548Packed 2548 r2548Den 2368 32 52 := @join r2548Packed 2548 r2548Den 2368 16 16 1 51 r2548G148 r2548G149
private theorem r2548S2400N32 : Budget r2548Packed 2548 r2548Den 2400 32 40 := @join r2548Packed 2548 r2548Den 2400 16 16 24 16 r2548G150 r2548G151
private theorem r2548S2432N32 : Budget r2548Packed 2548 r2548Den 2432 32 30 := @join r2548Packed 2548 r2548Den 2432 16 16 19 11 r2548G152 r2548G153
private theorem r2548S2464N32 : Budget r2548Packed 2548 r2548Den 2464 32 25 := @join r2548Packed 2548 r2548Den 2464 16 16 13 12 r2548G154 r2548G155
private theorem r2548S2496N32 : Budget r2548Packed 2548 r2548Den 2496 32 33 := @join r2548Packed 2548 r2548Den 2496 16 16 20 13 r2548G156 r2548G157
private theorem r2548S2528N32 : Budget r2548Packed 2548 r2548Den 2528 32 38 := @join r2548Packed 2548 r2548Den 2528 16 16 17 21 r2548G158 r2548G159
private theorem r2548S2560N32 : Budget r2548Packed 2548 r2548Den 2560 32 71 := @join r2548Packed 2548 r2548Den 2560 16 16 41 30 r2548G160 r2548G161
private theorem r2548S2592N32 : Budget r2548Packed 2548 r2548Den 2592 32 91 := @join r2548Packed 2548 r2548Den 2592 16 16 61 30 r2548G162 r2548G163
private theorem r2548S2624N32 : Budget r2548Packed 2548 r2548Den 2624 32 259 := @join r2548Packed 2548 r2548Den 2624 16 16 133 126 r2548G164 r2548G165
private theorem r2548S2656N32 : Budget r2548Packed 2548 r2548Den 2656 32 206 := @join r2548Packed 2548 r2548Den 2656 16 16 111 95 r2548G166 r2548G167
private theorem r2548S2688N20 : Budget r2548Packed 2548 r2548Den 2688 20 3 := @join r2548Packed 2548 r2548Den 2688 16 4 3 0 r2548G168 r2548G169
private theorem r2548S2304N64 : Budget r2548Packed 2548 r2548Den 2304 64 4 := @join r2548Packed 2548 r2548Den 2304 32 32 2 2 r2548S2304N32 r2548S2336N32
private theorem r2548S2368N64 : Budget r2548Packed 2548 r2548Den 2368 64 92 := @join r2548Packed 2548 r2548Den 2368 32 32 52 40 r2548S2368N32 r2548S2400N32
private theorem r2548S2432N64 : Budget r2548Packed 2548 r2548Den 2432 64 55 := @join r2548Packed 2548 r2548Den 2432 32 32 30 25 r2548S2432N32 r2548S2464N32
private theorem r2548S2496N64 : Budget r2548Packed 2548 r2548Den 2496 64 71 := @join r2548Packed 2548 r2548Den 2496 32 32 33 38 r2548S2496N32 r2548S2528N32
private theorem r2548S2560N64 : Budget r2548Packed 2548 r2548Den 2560 64 162 := @join r2548Packed 2548 r2548Den 2560 32 32 71 91 r2548S2560N32 r2548S2592N32
private theorem r2548S2624N64 : Budget r2548Packed 2548 r2548Den 2624 64 465 := @join r2548Packed 2548 r2548Den 2624 32 32 259 206 r2548S2624N32 r2548S2656N32
private theorem r2548S2304N128 : Budget r2548Packed 2548 r2548Den 2304 128 96 := @join r2548Packed 2548 r2548Den 2304 64 64 4 92 r2548S2304N64 r2548S2368N64
private theorem r2548S2432N128 : Budget r2548Packed 2548 r2548Den 2432 128 126 := @join r2548Packed 2548 r2548Den 2432 64 64 55 71 r2548S2432N64 r2548S2496N64
private theorem r2548S2560N128 : Budget r2548Packed 2548 r2548Den 2560 128 627 := @join r2548Packed 2548 r2548Den 2560 64 64 162 465 r2548S2560N64 r2548S2624N64
private theorem r2548S2304N256 : Budget r2548Packed 2548 r2548Den 2304 256 222 := @join r2548Packed 2548 r2548Den 2304 128 128 96 126 r2548S2304N128 r2548S2432N128
private theorem r2548S2560N148 : Budget r2548Packed 2548 r2548Den 2560 148 630 := @join r2548Packed 2548 r2548Den 2560 128 20 627 3 r2548S2560N128 r2548S2688N20
private theorem r2548S2304N404 : Budget r2548Packed 2548 r2548Den 2304 404 852 := @join r2548Packed 2548 r2548Den 2304 256 148 222 630 r2548S2304N256 r2548S2560N148
theorem r2548Part3 : Budget r2548Packed 2548 r2548Den 2304 404 852 := r2548S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
