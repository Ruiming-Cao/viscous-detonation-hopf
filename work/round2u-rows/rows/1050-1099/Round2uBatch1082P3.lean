import Round2uBatch1082Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1082G144 : Budget r1082Packed 1082 r1082Den 2304 16 1 := by decide +kernel
private theorem r1082G145 : Budget r1082Packed 1082 r1082Den 2320 16 1 := by decide +kernel
private theorem r1082G146 : Budget r1082Packed 1082 r1082Den 2336 16 1 := by decide +kernel
private theorem r1082G147 : Budget r1082Packed 1082 r1082Den 2352 16 1 := by decide +kernel
private theorem r1082G148 : Budget r1082Packed 1082 r1082Den 2368 16 1 := by decide +kernel
private theorem r1082G149 : Budget r1082Packed 1082 r1082Den 2384 16 1 := by decide +kernel
private theorem r1082G150 : Budget r1082Packed 1082 r1082Den 2400 16 1 := by decide +kernel
private theorem r1082G151 : Budget r1082Packed 1082 r1082Den 2416 16 1 := by decide +kernel
private theorem r1082G152 : Budget r1082Packed 1082 r1082Den 2432 16 1 := by decide +kernel
private theorem r1082G153 : Budget r1082Packed 1082 r1082Den 2448 16 1 := by decide +kernel
private theorem r1082G154 : Budget r1082Packed 1082 r1082Den 2464 16 1 := by decide +kernel
private theorem r1082G155 : Budget r1082Packed 1082 r1082Den 2480 16 1 := by decide +kernel
private theorem r1082G156 : Budget r1082Packed 1082 r1082Den 2496 16 1 := by decide +kernel
private theorem r1082G157 : Budget r1082Packed 1082 r1082Den 2512 16 1 := by decide +kernel
private theorem r1082G158 : Budget r1082Packed 1082 r1082Den 2528 16 1 := by decide +kernel
private theorem r1082G159 : Budget r1082Packed 1082 r1082Den 2544 16 1 := by decide +kernel
private theorem r1082G160 : Budget r1082Packed 1082 r1082Den 2560 16 1 := by decide +kernel
private theorem r1082G161 : Budget r1082Packed 1082 r1082Den 2576 16 1 := by decide +kernel
private theorem r1082G162 : Budget r1082Packed 1082 r1082Den 2592 16 1 := by decide +kernel
private theorem r1082G163 : Budget r1082Packed 1082 r1082Den 2608 16 1 := by decide +kernel
private theorem r1082G164 : Budget r1082Packed 1082 r1082Den 2624 16 1 := by decide +kernel
private theorem r1082G165 : Budget r1082Packed 1082 r1082Den 2640 16 1 := by decide +kernel
private theorem r1082G166 : Budget r1082Packed 1082 r1082Den 2656 16 1 := by decide +kernel
private theorem r1082G167 : Budget r1082Packed 1082 r1082Den 2672 16 1 := by decide +kernel
private theorem r1082G168 : Budget r1082Packed 1082 r1082Den 2688 16 1 := by decide +kernel
private theorem r1082G169 : Budget r1082Packed 1082 r1082Den 2704 4 0 := by decide +kernel
private theorem r1082S2304N32 : Budget r1082Packed 1082 r1082Den 2304 32 2 := @join r1082Packed 1082 r1082Den 2304 16 16 1 1 r1082G144 r1082G145
private theorem r1082S2336N32 : Budget r1082Packed 1082 r1082Den 2336 32 2 := @join r1082Packed 1082 r1082Den 2336 16 16 1 1 r1082G146 r1082G147
private theorem r1082S2368N32 : Budget r1082Packed 1082 r1082Den 2368 32 2 := @join r1082Packed 1082 r1082Den 2368 16 16 1 1 r1082G148 r1082G149
private theorem r1082S2400N32 : Budget r1082Packed 1082 r1082Den 2400 32 2 := @join r1082Packed 1082 r1082Den 2400 16 16 1 1 r1082G150 r1082G151
private theorem r1082S2432N32 : Budget r1082Packed 1082 r1082Den 2432 32 2 := @join r1082Packed 1082 r1082Den 2432 16 16 1 1 r1082G152 r1082G153
private theorem r1082S2464N32 : Budget r1082Packed 1082 r1082Den 2464 32 2 := @join r1082Packed 1082 r1082Den 2464 16 16 1 1 r1082G154 r1082G155
private theorem r1082S2496N32 : Budget r1082Packed 1082 r1082Den 2496 32 2 := @join r1082Packed 1082 r1082Den 2496 16 16 1 1 r1082G156 r1082G157
private theorem r1082S2528N32 : Budget r1082Packed 1082 r1082Den 2528 32 2 := @join r1082Packed 1082 r1082Den 2528 16 16 1 1 r1082G158 r1082G159
private theorem r1082S2560N32 : Budget r1082Packed 1082 r1082Den 2560 32 2 := @join r1082Packed 1082 r1082Den 2560 16 16 1 1 r1082G160 r1082G161
private theorem r1082S2592N32 : Budget r1082Packed 1082 r1082Den 2592 32 2 := @join r1082Packed 1082 r1082Den 2592 16 16 1 1 r1082G162 r1082G163
private theorem r1082S2624N32 : Budget r1082Packed 1082 r1082Den 2624 32 2 := @join r1082Packed 1082 r1082Den 2624 16 16 1 1 r1082G164 r1082G165
private theorem r1082S2656N32 : Budget r1082Packed 1082 r1082Den 2656 32 2 := @join r1082Packed 1082 r1082Den 2656 16 16 1 1 r1082G166 r1082G167
private theorem r1082S2688N20 : Budget r1082Packed 1082 r1082Den 2688 20 1 := @join r1082Packed 1082 r1082Den 2688 16 4 1 0 r1082G168 r1082G169
private theorem r1082S2304N64 : Budget r1082Packed 1082 r1082Den 2304 64 4 := @join r1082Packed 1082 r1082Den 2304 32 32 2 2 r1082S2304N32 r1082S2336N32
private theorem r1082S2368N64 : Budget r1082Packed 1082 r1082Den 2368 64 4 := @join r1082Packed 1082 r1082Den 2368 32 32 2 2 r1082S2368N32 r1082S2400N32
private theorem r1082S2432N64 : Budget r1082Packed 1082 r1082Den 2432 64 4 := @join r1082Packed 1082 r1082Den 2432 32 32 2 2 r1082S2432N32 r1082S2464N32
private theorem r1082S2496N64 : Budget r1082Packed 1082 r1082Den 2496 64 4 := @join r1082Packed 1082 r1082Den 2496 32 32 2 2 r1082S2496N32 r1082S2528N32
private theorem r1082S2560N64 : Budget r1082Packed 1082 r1082Den 2560 64 4 := @join r1082Packed 1082 r1082Den 2560 32 32 2 2 r1082S2560N32 r1082S2592N32
private theorem r1082S2624N64 : Budget r1082Packed 1082 r1082Den 2624 64 4 := @join r1082Packed 1082 r1082Den 2624 32 32 2 2 r1082S2624N32 r1082S2656N32
private theorem r1082S2304N128 : Budget r1082Packed 1082 r1082Den 2304 128 8 := @join r1082Packed 1082 r1082Den 2304 64 64 4 4 r1082S2304N64 r1082S2368N64
private theorem r1082S2432N128 : Budget r1082Packed 1082 r1082Den 2432 128 8 := @join r1082Packed 1082 r1082Den 2432 64 64 4 4 r1082S2432N64 r1082S2496N64
private theorem r1082S2560N128 : Budget r1082Packed 1082 r1082Den 2560 128 8 := @join r1082Packed 1082 r1082Den 2560 64 64 4 4 r1082S2560N64 r1082S2624N64
private theorem r1082S2304N256 : Budget r1082Packed 1082 r1082Den 2304 256 16 := @join r1082Packed 1082 r1082Den 2304 128 128 8 8 r1082S2304N128 r1082S2432N128
private theorem r1082S2560N148 : Budget r1082Packed 1082 r1082Den 2560 148 9 := @join r1082Packed 1082 r1082Den 2560 128 20 8 1 r1082S2560N128 r1082S2688N20
private theorem r1082S2304N404 : Budget r1082Packed 1082 r1082Den 2304 404 25 := @join r1082Packed 1082 r1082Den 2304 256 148 16 9 r1082S2304N256 r1082S2560N148
theorem r1082Part3 : Budget r1082Packed 1082 r1082Den 2304 404 25 := r1082S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
