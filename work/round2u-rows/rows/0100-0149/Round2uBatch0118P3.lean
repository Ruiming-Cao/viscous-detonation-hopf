import Round2uBatch0118Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0118G144 : Budget r0118Packed 118 r0118Den 2304 16 1 := by decide +kernel
private theorem r0118G145 : Budget r0118Packed 118 r0118Den 2320 16 1 := by decide +kernel
private theorem r0118G146 : Budget r0118Packed 118 r0118Den 2336 16 1 := by decide +kernel
private theorem r0118G147 : Budget r0118Packed 118 r0118Den 2352 16 1 := by decide +kernel
private theorem r0118G148 : Budget r0118Packed 118 r0118Den 2368 16 1 := by decide +kernel
private theorem r0118G149 : Budget r0118Packed 118 r0118Den 2384 16 1 := by decide +kernel
private theorem r0118G150 : Budget r0118Packed 118 r0118Den 2400 16 1 := by decide +kernel
private theorem r0118G151 : Budget r0118Packed 118 r0118Den 2416 16 1 := by decide +kernel
private theorem r0118G152 : Budget r0118Packed 118 r0118Den 2432 16 1 := by decide +kernel
private theorem r0118G153 : Budget r0118Packed 118 r0118Den 2448 16 1 := by decide +kernel
private theorem r0118G154 : Budget r0118Packed 118 r0118Den 2464 16 1 := by decide +kernel
private theorem r0118G155 : Budget r0118Packed 118 r0118Den 2480 16 1 := by decide +kernel
private theorem r0118G156 : Budget r0118Packed 118 r0118Den 2496 16 1 := by decide +kernel
private theorem r0118G157 : Budget r0118Packed 118 r0118Den 2512 16 1 := by decide +kernel
private theorem r0118G158 : Budget r0118Packed 118 r0118Den 2528 16 1 := by decide +kernel
private theorem r0118G159 : Budget r0118Packed 118 r0118Den 2544 16 1 := by decide +kernel
private theorem r0118G160 : Budget r0118Packed 118 r0118Den 2560 16 1 := by decide +kernel
private theorem r0118G161 : Budget r0118Packed 118 r0118Den 2576 16 1 := by decide +kernel
private theorem r0118G162 : Budget r0118Packed 118 r0118Den 2592 16 1 := by decide +kernel
private theorem r0118G163 : Budget r0118Packed 118 r0118Den 2608 16 1 := by decide +kernel
private theorem r0118G164 : Budget r0118Packed 118 r0118Den 2624 16 1 := by decide +kernel
private theorem r0118G165 : Budget r0118Packed 118 r0118Den 2640 16 1 := by decide +kernel
private theorem r0118G166 : Budget r0118Packed 118 r0118Den 2656 16 1 := by decide +kernel
private theorem r0118G167 : Budget r0118Packed 118 r0118Den 2672 16 1 := by decide +kernel
private theorem r0118G168 : Budget r0118Packed 118 r0118Den 2688 16 1 := by decide +kernel
private theorem r0118G169 : Budget r0118Packed 118 r0118Den 2704 4 0 := by decide +kernel
private theorem r0118S2304N32 : Budget r0118Packed 118 r0118Den 2304 32 2 := @join r0118Packed 118 r0118Den 2304 16 16 1 1 r0118G144 r0118G145
private theorem r0118S2336N32 : Budget r0118Packed 118 r0118Den 2336 32 2 := @join r0118Packed 118 r0118Den 2336 16 16 1 1 r0118G146 r0118G147
private theorem r0118S2368N32 : Budget r0118Packed 118 r0118Den 2368 32 2 := @join r0118Packed 118 r0118Den 2368 16 16 1 1 r0118G148 r0118G149
private theorem r0118S2400N32 : Budget r0118Packed 118 r0118Den 2400 32 2 := @join r0118Packed 118 r0118Den 2400 16 16 1 1 r0118G150 r0118G151
private theorem r0118S2432N32 : Budget r0118Packed 118 r0118Den 2432 32 2 := @join r0118Packed 118 r0118Den 2432 16 16 1 1 r0118G152 r0118G153
private theorem r0118S2464N32 : Budget r0118Packed 118 r0118Den 2464 32 2 := @join r0118Packed 118 r0118Den 2464 16 16 1 1 r0118G154 r0118G155
private theorem r0118S2496N32 : Budget r0118Packed 118 r0118Den 2496 32 2 := @join r0118Packed 118 r0118Den 2496 16 16 1 1 r0118G156 r0118G157
private theorem r0118S2528N32 : Budget r0118Packed 118 r0118Den 2528 32 2 := @join r0118Packed 118 r0118Den 2528 16 16 1 1 r0118G158 r0118G159
private theorem r0118S2560N32 : Budget r0118Packed 118 r0118Den 2560 32 2 := @join r0118Packed 118 r0118Den 2560 16 16 1 1 r0118G160 r0118G161
private theorem r0118S2592N32 : Budget r0118Packed 118 r0118Den 2592 32 2 := @join r0118Packed 118 r0118Den 2592 16 16 1 1 r0118G162 r0118G163
private theorem r0118S2624N32 : Budget r0118Packed 118 r0118Den 2624 32 2 := @join r0118Packed 118 r0118Den 2624 16 16 1 1 r0118G164 r0118G165
private theorem r0118S2656N32 : Budget r0118Packed 118 r0118Den 2656 32 2 := @join r0118Packed 118 r0118Den 2656 16 16 1 1 r0118G166 r0118G167
private theorem r0118S2688N20 : Budget r0118Packed 118 r0118Den 2688 20 1 := @join r0118Packed 118 r0118Den 2688 16 4 1 0 r0118G168 r0118G169
private theorem r0118S2304N64 : Budget r0118Packed 118 r0118Den 2304 64 4 := @join r0118Packed 118 r0118Den 2304 32 32 2 2 r0118S2304N32 r0118S2336N32
private theorem r0118S2368N64 : Budget r0118Packed 118 r0118Den 2368 64 4 := @join r0118Packed 118 r0118Den 2368 32 32 2 2 r0118S2368N32 r0118S2400N32
private theorem r0118S2432N64 : Budget r0118Packed 118 r0118Den 2432 64 4 := @join r0118Packed 118 r0118Den 2432 32 32 2 2 r0118S2432N32 r0118S2464N32
private theorem r0118S2496N64 : Budget r0118Packed 118 r0118Den 2496 64 4 := @join r0118Packed 118 r0118Den 2496 32 32 2 2 r0118S2496N32 r0118S2528N32
private theorem r0118S2560N64 : Budget r0118Packed 118 r0118Den 2560 64 4 := @join r0118Packed 118 r0118Den 2560 32 32 2 2 r0118S2560N32 r0118S2592N32
private theorem r0118S2624N64 : Budget r0118Packed 118 r0118Den 2624 64 4 := @join r0118Packed 118 r0118Den 2624 32 32 2 2 r0118S2624N32 r0118S2656N32
private theorem r0118S2304N128 : Budget r0118Packed 118 r0118Den 2304 128 8 := @join r0118Packed 118 r0118Den 2304 64 64 4 4 r0118S2304N64 r0118S2368N64
private theorem r0118S2432N128 : Budget r0118Packed 118 r0118Den 2432 128 8 := @join r0118Packed 118 r0118Den 2432 64 64 4 4 r0118S2432N64 r0118S2496N64
private theorem r0118S2560N128 : Budget r0118Packed 118 r0118Den 2560 128 8 := @join r0118Packed 118 r0118Den 2560 64 64 4 4 r0118S2560N64 r0118S2624N64
private theorem r0118S2304N256 : Budget r0118Packed 118 r0118Den 2304 256 16 := @join r0118Packed 118 r0118Den 2304 128 128 8 8 r0118S2304N128 r0118S2432N128
private theorem r0118S2560N148 : Budget r0118Packed 118 r0118Den 2560 148 9 := @join r0118Packed 118 r0118Den 2560 128 20 8 1 r0118S2560N128 r0118S2688N20
private theorem r0118S2304N404 : Budget r0118Packed 118 r0118Den 2304 404 25 := @join r0118Packed 118 r0118Den 2304 256 148 16 9 r0118S2304N256 r0118S2560N148
theorem r0118Part3 : Budget r0118Packed 118 r0118Den 2304 404 25 := r0118S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
