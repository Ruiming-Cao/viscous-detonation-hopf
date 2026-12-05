import Round2uBatch2210Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2210G144 : Budget r2210Packed 2210 r2210Den 2304 16 5 := by decide +kernel
private theorem r2210G145 : Budget r2210Packed 2210 r2210Den 2320 16 2 := by decide +kernel
private theorem r2210G146 : Budget r2210Packed 2210 r2210Den 2336 16 2 := by decide +kernel
private theorem r2210G147 : Budget r2210Packed 2210 r2210Den 2352 16 1 := by decide +kernel
private theorem r2210G148 : Budget r2210Packed 2210 r2210Den 2368 16 1 := by decide +kernel
private theorem r2210G149 : Budget r2210Packed 2210 r2210Den 2384 16 1 := by decide +kernel
private theorem r2210G150 : Budget r2210Packed 2210 r2210Den 2400 16 1 := by decide +kernel
private theorem r2210G151 : Budget r2210Packed 2210 r2210Den 2416 16 1 := by decide +kernel
private theorem r2210G152 : Budget r2210Packed 2210 r2210Den 2432 16 1 := by decide +kernel
private theorem r2210G153 : Budget r2210Packed 2210 r2210Den 2448 16 1 := by decide +kernel
private theorem r2210G154 : Budget r2210Packed 2210 r2210Den 2464 16 1 := by decide +kernel
private theorem r2210G155 : Budget r2210Packed 2210 r2210Den 2480 16 1 := by decide +kernel
private theorem r2210G156 : Budget r2210Packed 2210 r2210Den 2496 16 1 := by decide +kernel
private theorem r2210G157 : Budget r2210Packed 2210 r2210Den 2512 16 1 := by decide +kernel
private theorem r2210G158 : Budget r2210Packed 2210 r2210Den 2528 16 1 := by decide +kernel
private theorem r2210G159 : Budget r2210Packed 2210 r2210Den 2544 16 1 := by decide +kernel
private theorem r2210G160 : Budget r2210Packed 2210 r2210Den 2560 16 1 := by decide +kernel
private theorem r2210G161 : Budget r2210Packed 2210 r2210Den 2576 16 1 := by decide +kernel
private theorem r2210G162 : Budget r2210Packed 2210 r2210Den 2592 16 1 := by decide +kernel
private theorem r2210G163 : Budget r2210Packed 2210 r2210Den 2608 16 2 := by decide +kernel
private theorem r2210G164 : Budget r2210Packed 2210 r2210Den 2624 16 2 := by decide +kernel
private theorem r2210G165 : Budget r2210Packed 2210 r2210Den 2640 16 2 := by decide +kernel
private theorem r2210G166 : Budget r2210Packed 2210 r2210Den 2656 16 3 := by decide +kernel
private theorem r2210G167 : Budget r2210Packed 2210 r2210Den 2672 16 3 := by decide +kernel
private theorem r2210G168 : Budget r2210Packed 2210 r2210Den 2688 16 1 := by decide +kernel
private theorem r2210G169 : Budget r2210Packed 2210 r2210Den 2704 4 0 := by decide +kernel
private theorem r2210S2304N32 : Budget r2210Packed 2210 r2210Den 2304 32 7 := @join r2210Packed 2210 r2210Den 2304 16 16 5 2 r2210G144 r2210G145
private theorem r2210S2336N32 : Budget r2210Packed 2210 r2210Den 2336 32 3 := @join r2210Packed 2210 r2210Den 2336 16 16 2 1 r2210G146 r2210G147
private theorem r2210S2368N32 : Budget r2210Packed 2210 r2210Den 2368 32 2 := @join r2210Packed 2210 r2210Den 2368 16 16 1 1 r2210G148 r2210G149
private theorem r2210S2400N32 : Budget r2210Packed 2210 r2210Den 2400 32 2 := @join r2210Packed 2210 r2210Den 2400 16 16 1 1 r2210G150 r2210G151
private theorem r2210S2432N32 : Budget r2210Packed 2210 r2210Den 2432 32 2 := @join r2210Packed 2210 r2210Den 2432 16 16 1 1 r2210G152 r2210G153
private theorem r2210S2464N32 : Budget r2210Packed 2210 r2210Den 2464 32 2 := @join r2210Packed 2210 r2210Den 2464 16 16 1 1 r2210G154 r2210G155
private theorem r2210S2496N32 : Budget r2210Packed 2210 r2210Den 2496 32 2 := @join r2210Packed 2210 r2210Den 2496 16 16 1 1 r2210G156 r2210G157
private theorem r2210S2528N32 : Budget r2210Packed 2210 r2210Den 2528 32 2 := @join r2210Packed 2210 r2210Den 2528 16 16 1 1 r2210G158 r2210G159
private theorem r2210S2560N32 : Budget r2210Packed 2210 r2210Den 2560 32 2 := @join r2210Packed 2210 r2210Den 2560 16 16 1 1 r2210G160 r2210G161
private theorem r2210S2592N32 : Budget r2210Packed 2210 r2210Den 2592 32 3 := @join r2210Packed 2210 r2210Den 2592 16 16 1 2 r2210G162 r2210G163
private theorem r2210S2624N32 : Budget r2210Packed 2210 r2210Den 2624 32 4 := @join r2210Packed 2210 r2210Den 2624 16 16 2 2 r2210G164 r2210G165
private theorem r2210S2656N32 : Budget r2210Packed 2210 r2210Den 2656 32 6 := @join r2210Packed 2210 r2210Den 2656 16 16 3 3 r2210G166 r2210G167
private theorem r2210S2688N20 : Budget r2210Packed 2210 r2210Den 2688 20 1 := @join r2210Packed 2210 r2210Den 2688 16 4 1 0 r2210G168 r2210G169
private theorem r2210S2304N64 : Budget r2210Packed 2210 r2210Den 2304 64 10 := @join r2210Packed 2210 r2210Den 2304 32 32 7 3 r2210S2304N32 r2210S2336N32
private theorem r2210S2368N64 : Budget r2210Packed 2210 r2210Den 2368 64 4 := @join r2210Packed 2210 r2210Den 2368 32 32 2 2 r2210S2368N32 r2210S2400N32
private theorem r2210S2432N64 : Budget r2210Packed 2210 r2210Den 2432 64 4 := @join r2210Packed 2210 r2210Den 2432 32 32 2 2 r2210S2432N32 r2210S2464N32
private theorem r2210S2496N64 : Budget r2210Packed 2210 r2210Den 2496 64 4 := @join r2210Packed 2210 r2210Den 2496 32 32 2 2 r2210S2496N32 r2210S2528N32
private theorem r2210S2560N64 : Budget r2210Packed 2210 r2210Den 2560 64 5 := @join r2210Packed 2210 r2210Den 2560 32 32 2 3 r2210S2560N32 r2210S2592N32
private theorem r2210S2624N64 : Budget r2210Packed 2210 r2210Den 2624 64 10 := @join r2210Packed 2210 r2210Den 2624 32 32 4 6 r2210S2624N32 r2210S2656N32
private theorem r2210S2304N128 : Budget r2210Packed 2210 r2210Den 2304 128 14 := @join r2210Packed 2210 r2210Den 2304 64 64 10 4 r2210S2304N64 r2210S2368N64
private theorem r2210S2432N128 : Budget r2210Packed 2210 r2210Den 2432 128 8 := @join r2210Packed 2210 r2210Den 2432 64 64 4 4 r2210S2432N64 r2210S2496N64
private theorem r2210S2560N128 : Budget r2210Packed 2210 r2210Den 2560 128 15 := @join r2210Packed 2210 r2210Den 2560 64 64 5 10 r2210S2560N64 r2210S2624N64
private theorem r2210S2304N256 : Budget r2210Packed 2210 r2210Den 2304 256 22 := @join r2210Packed 2210 r2210Den 2304 128 128 14 8 r2210S2304N128 r2210S2432N128
private theorem r2210S2560N148 : Budget r2210Packed 2210 r2210Den 2560 148 16 := @join r2210Packed 2210 r2210Den 2560 128 20 15 1 r2210S2560N128 r2210S2688N20
private theorem r2210S2304N404 : Budget r2210Packed 2210 r2210Den 2304 404 38 := @join r2210Packed 2210 r2210Den 2304 256 148 22 16 r2210S2304N256 r2210S2560N148
theorem r2210Part3 : Budget r2210Packed 2210 r2210Den 2304 404 38 := r2210S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
