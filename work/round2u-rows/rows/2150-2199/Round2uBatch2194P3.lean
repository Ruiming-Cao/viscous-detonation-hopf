import Round2uBatch2194Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2194G144 : Budget r2194Packed 2194 r2194Den 2304 16 2 := by decide +kernel
private theorem r2194G145 : Budget r2194Packed 2194 r2194Den 2320 16 3 := by decide +kernel
private theorem r2194G146 : Budget r2194Packed 2194 r2194Den 2336 16 1 := by decide +kernel
private theorem r2194G147 : Budget r2194Packed 2194 r2194Den 2352 16 1 := by decide +kernel
private theorem r2194G148 : Budget r2194Packed 2194 r2194Den 2368 16 1 := by decide +kernel
private theorem r2194G149 : Budget r2194Packed 2194 r2194Den 2384 16 1 := by decide +kernel
private theorem r2194G150 : Budget r2194Packed 2194 r2194Den 2400 16 1 := by decide +kernel
private theorem r2194G151 : Budget r2194Packed 2194 r2194Den 2416 16 1 := by decide +kernel
private theorem r2194G152 : Budget r2194Packed 2194 r2194Den 2432 16 1 := by decide +kernel
private theorem r2194G153 : Budget r2194Packed 2194 r2194Den 2448 16 1 := by decide +kernel
private theorem r2194G154 : Budget r2194Packed 2194 r2194Den 2464 16 1 := by decide +kernel
private theorem r2194G155 : Budget r2194Packed 2194 r2194Den 2480 16 1 := by decide +kernel
private theorem r2194G156 : Budget r2194Packed 2194 r2194Den 2496 16 1 := by decide +kernel
private theorem r2194G157 : Budget r2194Packed 2194 r2194Den 2512 16 1 := by decide +kernel
private theorem r2194G158 : Budget r2194Packed 2194 r2194Den 2528 16 1 := by decide +kernel
private theorem r2194G159 : Budget r2194Packed 2194 r2194Den 2544 16 1 := by decide +kernel
private theorem r2194G160 : Budget r2194Packed 2194 r2194Den 2560 16 1 := by decide +kernel
private theorem r2194G161 : Budget r2194Packed 2194 r2194Den 2576 16 1 := by decide +kernel
private theorem r2194G162 : Budget r2194Packed 2194 r2194Den 2592 16 1 := by decide +kernel
private theorem r2194G163 : Budget r2194Packed 2194 r2194Den 2608 16 1 := by decide +kernel
private theorem r2194G164 : Budget r2194Packed 2194 r2194Den 2624 16 1 := by decide +kernel
private theorem r2194G165 : Budget r2194Packed 2194 r2194Den 2640 16 2 := by decide +kernel
private theorem r2194G166 : Budget r2194Packed 2194 r2194Den 2656 16 2 := by decide +kernel
private theorem r2194G167 : Budget r2194Packed 2194 r2194Den 2672 16 2 := by decide +kernel
private theorem r2194G168 : Budget r2194Packed 2194 r2194Den 2688 16 1 := by decide +kernel
private theorem r2194G169 : Budget r2194Packed 2194 r2194Den 2704 4 0 := by decide +kernel
private theorem r2194S2304N32 : Budget r2194Packed 2194 r2194Den 2304 32 5 := @join r2194Packed 2194 r2194Den 2304 16 16 2 3 r2194G144 r2194G145
private theorem r2194S2336N32 : Budget r2194Packed 2194 r2194Den 2336 32 2 := @join r2194Packed 2194 r2194Den 2336 16 16 1 1 r2194G146 r2194G147
private theorem r2194S2368N32 : Budget r2194Packed 2194 r2194Den 2368 32 2 := @join r2194Packed 2194 r2194Den 2368 16 16 1 1 r2194G148 r2194G149
private theorem r2194S2400N32 : Budget r2194Packed 2194 r2194Den 2400 32 2 := @join r2194Packed 2194 r2194Den 2400 16 16 1 1 r2194G150 r2194G151
private theorem r2194S2432N32 : Budget r2194Packed 2194 r2194Den 2432 32 2 := @join r2194Packed 2194 r2194Den 2432 16 16 1 1 r2194G152 r2194G153
private theorem r2194S2464N32 : Budget r2194Packed 2194 r2194Den 2464 32 2 := @join r2194Packed 2194 r2194Den 2464 16 16 1 1 r2194G154 r2194G155
private theorem r2194S2496N32 : Budget r2194Packed 2194 r2194Den 2496 32 2 := @join r2194Packed 2194 r2194Den 2496 16 16 1 1 r2194G156 r2194G157
private theorem r2194S2528N32 : Budget r2194Packed 2194 r2194Den 2528 32 2 := @join r2194Packed 2194 r2194Den 2528 16 16 1 1 r2194G158 r2194G159
private theorem r2194S2560N32 : Budget r2194Packed 2194 r2194Den 2560 32 2 := @join r2194Packed 2194 r2194Den 2560 16 16 1 1 r2194G160 r2194G161
private theorem r2194S2592N32 : Budget r2194Packed 2194 r2194Den 2592 32 2 := @join r2194Packed 2194 r2194Den 2592 16 16 1 1 r2194G162 r2194G163
private theorem r2194S2624N32 : Budget r2194Packed 2194 r2194Den 2624 32 3 := @join r2194Packed 2194 r2194Den 2624 16 16 1 2 r2194G164 r2194G165
private theorem r2194S2656N32 : Budget r2194Packed 2194 r2194Den 2656 32 4 := @join r2194Packed 2194 r2194Den 2656 16 16 2 2 r2194G166 r2194G167
private theorem r2194S2688N20 : Budget r2194Packed 2194 r2194Den 2688 20 1 := @join r2194Packed 2194 r2194Den 2688 16 4 1 0 r2194G168 r2194G169
private theorem r2194S2304N64 : Budget r2194Packed 2194 r2194Den 2304 64 7 := @join r2194Packed 2194 r2194Den 2304 32 32 5 2 r2194S2304N32 r2194S2336N32
private theorem r2194S2368N64 : Budget r2194Packed 2194 r2194Den 2368 64 4 := @join r2194Packed 2194 r2194Den 2368 32 32 2 2 r2194S2368N32 r2194S2400N32
private theorem r2194S2432N64 : Budget r2194Packed 2194 r2194Den 2432 64 4 := @join r2194Packed 2194 r2194Den 2432 32 32 2 2 r2194S2432N32 r2194S2464N32
private theorem r2194S2496N64 : Budget r2194Packed 2194 r2194Den 2496 64 4 := @join r2194Packed 2194 r2194Den 2496 32 32 2 2 r2194S2496N32 r2194S2528N32
private theorem r2194S2560N64 : Budget r2194Packed 2194 r2194Den 2560 64 4 := @join r2194Packed 2194 r2194Den 2560 32 32 2 2 r2194S2560N32 r2194S2592N32
private theorem r2194S2624N64 : Budget r2194Packed 2194 r2194Den 2624 64 7 := @join r2194Packed 2194 r2194Den 2624 32 32 3 4 r2194S2624N32 r2194S2656N32
private theorem r2194S2304N128 : Budget r2194Packed 2194 r2194Den 2304 128 11 := @join r2194Packed 2194 r2194Den 2304 64 64 7 4 r2194S2304N64 r2194S2368N64
private theorem r2194S2432N128 : Budget r2194Packed 2194 r2194Den 2432 128 8 := @join r2194Packed 2194 r2194Den 2432 64 64 4 4 r2194S2432N64 r2194S2496N64
private theorem r2194S2560N128 : Budget r2194Packed 2194 r2194Den 2560 128 11 := @join r2194Packed 2194 r2194Den 2560 64 64 4 7 r2194S2560N64 r2194S2624N64
private theorem r2194S2304N256 : Budget r2194Packed 2194 r2194Den 2304 256 19 := @join r2194Packed 2194 r2194Den 2304 128 128 11 8 r2194S2304N128 r2194S2432N128
private theorem r2194S2560N148 : Budget r2194Packed 2194 r2194Den 2560 148 12 := @join r2194Packed 2194 r2194Den 2560 128 20 11 1 r2194S2560N128 r2194S2688N20
private theorem r2194S2304N404 : Budget r2194Packed 2194 r2194Den 2304 404 31 := @join r2194Packed 2194 r2194Den 2304 256 148 19 12 r2194S2304N256 r2194S2560N148
theorem r2194Part3 : Budget r2194Packed 2194 r2194Den 2304 404 31 := r2194S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
