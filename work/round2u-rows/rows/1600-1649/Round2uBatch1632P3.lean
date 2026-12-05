import Round2uBatch1632Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1632G144 : Budget r1632Packed 1632 r1632Den 2304 16 1 := by decide +kernel
private theorem r1632G145 : Budget r1632Packed 1632 r1632Den 2320 16 1 := by decide +kernel
private theorem r1632G146 : Budget r1632Packed 1632 r1632Den 2336 16 1 := by decide +kernel
private theorem r1632G147 : Budget r1632Packed 1632 r1632Den 2352 16 1 := by decide +kernel
private theorem r1632G148 : Budget r1632Packed 1632 r1632Den 2368 16 1 := by decide +kernel
private theorem r1632G149 : Budget r1632Packed 1632 r1632Den 2384 16 1 := by decide +kernel
private theorem r1632G150 : Budget r1632Packed 1632 r1632Den 2400 16 1 := by decide +kernel
private theorem r1632G151 : Budget r1632Packed 1632 r1632Den 2416 16 1 := by decide +kernel
private theorem r1632G152 : Budget r1632Packed 1632 r1632Den 2432 16 1 := by decide +kernel
private theorem r1632G153 : Budget r1632Packed 1632 r1632Den 2448 16 1 := by decide +kernel
private theorem r1632G154 : Budget r1632Packed 1632 r1632Den 2464 16 1 := by decide +kernel
private theorem r1632G155 : Budget r1632Packed 1632 r1632Den 2480 16 1 := by decide +kernel
private theorem r1632G156 : Budget r1632Packed 1632 r1632Den 2496 16 1 := by decide +kernel
private theorem r1632G157 : Budget r1632Packed 1632 r1632Den 2512 16 1 := by decide +kernel
private theorem r1632G158 : Budget r1632Packed 1632 r1632Den 2528 16 1 := by decide +kernel
private theorem r1632G159 : Budget r1632Packed 1632 r1632Den 2544 16 1 := by decide +kernel
private theorem r1632G160 : Budget r1632Packed 1632 r1632Den 2560 16 1 := by decide +kernel
private theorem r1632G161 : Budget r1632Packed 1632 r1632Den 2576 16 1 := by decide +kernel
private theorem r1632G162 : Budget r1632Packed 1632 r1632Den 2592 16 1 := by decide +kernel
private theorem r1632G163 : Budget r1632Packed 1632 r1632Den 2608 16 1 := by decide +kernel
private theorem r1632G164 : Budget r1632Packed 1632 r1632Den 2624 16 1 := by decide +kernel
private theorem r1632G165 : Budget r1632Packed 1632 r1632Den 2640 16 1 := by decide +kernel
private theorem r1632G166 : Budget r1632Packed 1632 r1632Den 2656 16 1 := by decide +kernel
private theorem r1632G167 : Budget r1632Packed 1632 r1632Den 2672 16 1 := by decide +kernel
private theorem r1632G168 : Budget r1632Packed 1632 r1632Den 2688 16 1 := by decide +kernel
private theorem r1632G169 : Budget r1632Packed 1632 r1632Den 2704 4 0 := by decide +kernel
private theorem r1632S2304N32 : Budget r1632Packed 1632 r1632Den 2304 32 2 := @join r1632Packed 1632 r1632Den 2304 16 16 1 1 r1632G144 r1632G145
private theorem r1632S2336N32 : Budget r1632Packed 1632 r1632Den 2336 32 2 := @join r1632Packed 1632 r1632Den 2336 16 16 1 1 r1632G146 r1632G147
private theorem r1632S2368N32 : Budget r1632Packed 1632 r1632Den 2368 32 2 := @join r1632Packed 1632 r1632Den 2368 16 16 1 1 r1632G148 r1632G149
private theorem r1632S2400N32 : Budget r1632Packed 1632 r1632Den 2400 32 2 := @join r1632Packed 1632 r1632Den 2400 16 16 1 1 r1632G150 r1632G151
private theorem r1632S2432N32 : Budget r1632Packed 1632 r1632Den 2432 32 2 := @join r1632Packed 1632 r1632Den 2432 16 16 1 1 r1632G152 r1632G153
private theorem r1632S2464N32 : Budget r1632Packed 1632 r1632Den 2464 32 2 := @join r1632Packed 1632 r1632Den 2464 16 16 1 1 r1632G154 r1632G155
private theorem r1632S2496N32 : Budget r1632Packed 1632 r1632Den 2496 32 2 := @join r1632Packed 1632 r1632Den 2496 16 16 1 1 r1632G156 r1632G157
private theorem r1632S2528N32 : Budget r1632Packed 1632 r1632Den 2528 32 2 := @join r1632Packed 1632 r1632Den 2528 16 16 1 1 r1632G158 r1632G159
private theorem r1632S2560N32 : Budget r1632Packed 1632 r1632Den 2560 32 2 := @join r1632Packed 1632 r1632Den 2560 16 16 1 1 r1632G160 r1632G161
private theorem r1632S2592N32 : Budget r1632Packed 1632 r1632Den 2592 32 2 := @join r1632Packed 1632 r1632Den 2592 16 16 1 1 r1632G162 r1632G163
private theorem r1632S2624N32 : Budget r1632Packed 1632 r1632Den 2624 32 2 := @join r1632Packed 1632 r1632Den 2624 16 16 1 1 r1632G164 r1632G165
private theorem r1632S2656N32 : Budget r1632Packed 1632 r1632Den 2656 32 2 := @join r1632Packed 1632 r1632Den 2656 16 16 1 1 r1632G166 r1632G167
private theorem r1632S2688N20 : Budget r1632Packed 1632 r1632Den 2688 20 1 := @join r1632Packed 1632 r1632Den 2688 16 4 1 0 r1632G168 r1632G169
private theorem r1632S2304N64 : Budget r1632Packed 1632 r1632Den 2304 64 4 := @join r1632Packed 1632 r1632Den 2304 32 32 2 2 r1632S2304N32 r1632S2336N32
private theorem r1632S2368N64 : Budget r1632Packed 1632 r1632Den 2368 64 4 := @join r1632Packed 1632 r1632Den 2368 32 32 2 2 r1632S2368N32 r1632S2400N32
private theorem r1632S2432N64 : Budget r1632Packed 1632 r1632Den 2432 64 4 := @join r1632Packed 1632 r1632Den 2432 32 32 2 2 r1632S2432N32 r1632S2464N32
private theorem r1632S2496N64 : Budget r1632Packed 1632 r1632Den 2496 64 4 := @join r1632Packed 1632 r1632Den 2496 32 32 2 2 r1632S2496N32 r1632S2528N32
private theorem r1632S2560N64 : Budget r1632Packed 1632 r1632Den 2560 64 4 := @join r1632Packed 1632 r1632Den 2560 32 32 2 2 r1632S2560N32 r1632S2592N32
private theorem r1632S2624N64 : Budget r1632Packed 1632 r1632Den 2624 64 4 := @join r1632Packed 1632 r1632Den 2624 32 32 2 2 r1632S2624N32 r1632S2656N32
private theorem r1632S2304N128 : Budget r1632Packed 1632 r1632Den 2304 128 8 := @join r1632Packed 1632 r1632Den 2304 64 64 4 4 r1632S2304N64 r1632S2368N64
private theorem r1632S2432N128 : Budget r1632Packed 1632 r1632Den 2432 128 8 := @join r1632Packed 1632 r1632Den 2432 64 64 4 4 r1632S2432N64 r1632S2496N64
private theorem r1632S2560N128 : Budget r1632Packed 1632 r1632Den 2560 128 8 := @join r1632Packed 1632 r1632Den 2560 64 64 4 4 r1632S2560N64 r1632S2624N64
private theorem r1632S2304N256 : Budget r1632Packed 1632 r1632Den 2304 256 16 := @join r1632Packed 1632 r1632Den 2304 128 128 8 8 r1632S2304N128 r1632S2432N128
private theorem r1632S2560N148 : Budget r1632Packed 1632 r1632Den 2560 148 9 := @join r1632Packed 1632 r1632Den 2560 128 20 8 1 r1632S2560N128 r1632S2688N20
private theorem r1632S2304N404 : Budget r1632Packed 1632 r1632Den 2304 404 25 := @join r1632Packed 1632 r1632Den 2304 256 148 16 9 r1632S2304N256 r1632S2560N148
theorem r1632Part3 : Budget r1632Packed 1632 r1632Den 2304 404 25 := r1632S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
