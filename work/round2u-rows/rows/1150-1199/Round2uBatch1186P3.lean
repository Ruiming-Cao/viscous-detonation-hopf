import Round2uBatch1186Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1186G144 : Budget r1186Packed 1186 r1186Den 2304 16 2 := by decide +kernel
private theorem r1186G145 : Budget r1186Packed 1186 r1186Den 2320 16 1 := by decide +kernel
private theorem r1186G146 : Budget r1186Packed 1186 r1186Den 2336 16 1 := by decide +kernel
private theorem r1186G147 : Budget r1186Packed 1186 r1186Den 2352 16 1 := by decide +kernel
private theorem r1186G148 : Budget r1186Packed 1186 r1186Den 2368 16 1 := by decide +kernel
private theorem r1186G149 : Budget r1186Packed 1186 r1186Den 2384 16 1 := by decide +kernel
private theorem r1186G150 : Budget r1186Packed 1186 r1186Den 2400 16 1 := by decide +kernel
private theorem r1186G151 : Budget r1186Packed 1186 r1186Den 2416 16 1 := by decide +kernel
private theorem r1186G152 : Budget r1186Packed 1186 r1186Den 2432 16 1 := by decide +kernel
private theorem r1186G153 : Budget r1186Packed 1186 r1186Den 2448 16 1 := by decide +kernel
private theorem r1186G154 : Budget r1186Packed 1186 r1186Den 2464 16 1 := by decide +kernel
private theorem r1186G155 : Budget r1186Packed 1186 r1186Den 2480 16 1 := by decide +kernel
private theorem r1186G156 : Budget r1186Packed 1186 r1186Den 2496 16 1 := by decide +kernel
private theorem r1186G157 : Budget r1186Packed 1186 r1186Den 2512 16 1 := by decide +kernel
private theorem r1186G158 : Budget r1186Packed 1186 r1186Den 2528 16 1 := by decide +kernel
private theorem r1186G159 : Budget r1186Packed 1186 r1186Den 2544 16 1 := by decide +kernel
private theorem r1186G160 : Budget r1186Packed 1186 r1186Den 2560 16 1 := by decide +kernel
private theorem r1186G161 : Budget r1186Packed 1186 r1186Den 2576 16 1 := by decide +kernel
private theorem r1186G162 : Budget r1186Packed 1186 r1186Den 2592 16 1 := by decide +kernel
private theorem r1186G163 : Budget r1186Packed 1186 r1186Den 2608 16 1 := by decide +kernel
private theorem r1186G164 : Budget r1186Packed 1186 r1186Den 2624 16 1 := by decide +kernel
private theorem r1186G165 : Budget r1186Packed 1186 r1186Den 2640 16 1 := by decide +kernel
private theorem r1186G166 : Budget r1186Packed 1186 r1186Den 2656 16 1 := by decide +kernel
private theorem r1186G167 : Budget r1186Packed 1186 r1186Den 2672 16 1 := by decide +kernel
private theorem r1186G168 : Budget r1186Packed 1186 r1186Den 2688 16 1 := by decide +kernel
private theorem r1186G169 : Budget r1186Packed 1186 r1186Den 2704 4 0 := by decide +kernel
private theorem r1186S2304N32 : Budget r1186Packed 1186 r1186Den 2304 32 3 := @join r1186Packed 1186 r1186Den 2304 16 16 2 1 r1186G144 r1186G145
private theorem r1186S2336N32 : Budget r1186Packed 1186 r1186Den 2336 32 2 := @join r1186Packed 1186 r1186Den 2336 16 16 1 1 r1186G146 r1186G147
private theorem r1186S2368N32 : Budget r1186Packed 1186 r1186Den 2368 32 2 := @join r1186Packed 1186 r1186Den 2368 16 16 1 1 r1186G148 r1186G149
private theorem r1186S2400N32 : Budget r1186Packed 1186 r1186Den 2400 32 2 := @join r1186Packed 1186 r1186Den 2400 16 16 1 1 r1186G150 r1186G151
private theorem r1186S2432N32 : Budget r1186Packed 1186 r1186Den 2432 32 2 := @join r1186Packed 1186 r1186Den 2432 16 16 1 1 r1186G152 r1186G153
private theorem r1186S2464N32 : Budget r1186Packed 1186 r1186Den 2464 32 2 := @join r1186Packed 1186 r1186Den 2464 16 16 1 1 r1186G154 r1186G155
private theorem r1186S2496N32 : Budget r1186Packed 1186 r1186Den 2496 32 2 := @join r1186Packed 1186 r1186Den 2496 16 16 1 1 r1186G156 r1186G157
private theorem r1186S2528N32 : Budget r1186Packed 1186 r1186Den 2528 32 2 := @join r1186Packed 1186 r1186Den 2528 16 16 1 1 r1186G158 r1186G159
private theorem r1186S2560N32 : Budget r1186Packed 1186 r1186Den 2560 32 2 := @join r1186Packed 1186 r1186Den 2560 16 16 1 1 r1186G160 r1186G161
private theorem r1186S2592N32 : Budget r1186Packed 1186 r1186Den 2592 32 2 := @join r1186Packed 1186 r1186Den 2592 16 16 1 1 r1186G162 r1186G163
private theorem r1186S2624N32 : Budget r1186Packed 1186 r1186Den 2624 32 2 := @join r1186Packed 1186 r1186Den 2624 16 16 1 1 r1186G164 r1186G165
private theorem r1186S2656N32 : Budget r1186Packed 1186 r1186Den 2656 32 2 := @join r1186Packed 1186 r1186Den 2656 16 16 1 1 r1186G166 r1186G167
private theorem r1186S2688N20 : Budget r1186Packed 1186 r1186Den 2688 20 1 := @join r1186Packed 1186 r1186Den 2688 16 4 1 0 r1186G168 r1186G169
private theorem r1186S2304N64 : Budget r1186Packed 1186 r1186Den 2304 64 5 := @join r1186Packed 1186 r1186Den 2304 32 32 3 2 r1186S2304N32 r1186S2336N32
private theorem r1186S2368N64 : Budget r1186Packed 1186 r1186Den 2368 64 4 := @join r1186Packed 1186 r1186Den 2368 32 32 2 2 r1186S2368N32 r1186S2400N32
private theorem r1186S2432N64 : Budget r1186Packed 1186 r1186Den 2432 64 4 := @join r1186Packed 1186 r1186Den 2432 32 32 2 2 r1186S2432N32 r1186S2464N32
private theorem r1186S2496N64 : Budget r1186Packed 1186 r1186Den 2496 64 4 := @join r1186Packed 1186 r1186Den 2496 32 32 2 2 r1186S2496N32 r1186S2528N32
private theorem r1186S2560N64 : Budget r1186Packed 1186 r1186Den 2560 64 4 := @join r1186Packed 1186 r1186Den 2560 32 32 2 2 r1186S2560N32 r1186S2592N32
private theorem r1186S2624N64 : Budget r1186Packed 1186 r1186Den 2624 64 4 := @join r1186Packed 1186 r1186Den 2624 32 32 2 2 r1186S2624N32 r1186S2656N32
private theorem r1186S2304N128 : Budget r1186Packed 1186 r1186Den 2304 128 9 := @join r1186Packed 1186 r1186Den 2304 64 64 5 4 r1186S2304N64 r1186S2368N64
private theorem r1186S2432N128 : Budget r1186Packed 1186 r1186Den 2432 128 8 := @join r1186Packed 1186 r1186Den 2432 64 64 4 4 r1186S2432N64 r1186S2496N64
private theorem r1186S2560N128 : Budget r1186Packed 1186 r1186Den 2560 128 8 := @join r1186Packed 1186 r1186Den 2560 64 64 4 4 r1186S2560N64 r1186S2624N64
private theorem r1186S2304N256 : Budget r1186Packed 1186 r1186Den 2304 256 17 := @join r1186Packed 1186 r1186Den 2304 128 128 9 8 r1186S2304N128 r1186S2432N128
private theorem r1186S2560N148 : Budget r1186Packed 1186 r1186Den 2560 148 9 := @join r1186Packed 1186 r1186Den 2560 128 20 8 1 r1186S2560N128 r1186S2688N20
private theorem r1186S2304N404 : Budget r1186Packed 1186 r1186Den 2304 404 26 := @join r1186Packed 1186 r1186Den 2304 256 148 17 9 r1186S2304N256 r1186S2560N148
theorem r1186Part3 : Budget r1186Packed 1186 r1186Den 2304 404 26 := r1186S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
