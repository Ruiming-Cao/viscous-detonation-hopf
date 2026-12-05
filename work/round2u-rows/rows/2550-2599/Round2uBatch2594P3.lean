import Round2uBatch2594Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2594G144 : Budget r2594Packed 2594 r2594Den 2304 16 1 := by decide +kernel
private theorem r2594G145 : Budget r2594Packed 2594 r2594Den 2320 16 1 := by decide +kernel
private theorem r2594G146 : Budget r2594Packed 2594 r2594Den 2336 16 1 := by decide +kernel
private theorem r2594G147 : Budget r2594Packed 2594 r2594Den 2352 16 1 := by decide +kernel
private theorem r2594G148 : Budget r2594Packed 2594 r2594Den 2368 16 6 := by decide +kernel
private theorem r2594G149 : Budget r2594Packed 2594 r2594Den 2384 16 136 := by decide +kernel
private theorem r2594G150 : Budget r2594Packed 2594 r2594Den 2400 16 133 := by decide +kernel
private theorem r2594G151 : Budget r2594Packed 2594 r2594Den 2416 16 51 := by decide +kernel
private theorem r2594G152 : Budget r2594Packed 2594 r2594Den 2432 16 53 := by decide +kernel
private theorem r2594G153 : Budget r2594Packed 2594 r2594Den 2448 16 85 := by decide +kernel
private theorem r2594G154 : Budget r2594Packed 2594 r2594Den 2464 16 46 := by decide +kernel
private theorem r2594G155 : Budget r2594Packed 2594 r2594Den 2480 16 91 := by decide +kernel
private theorem r2594G156 : Budget r2594Packed 2594 r2594Den 2496 16 110 := by decide +kernel
private theorem r2594G157 : Budget r2594Packed 2594 r2594Den 2512 16 109 := by decide +kernel
private theorem r2594G158 : Budget r2594Packed 2594 r2594Den 2528 16 87 := by decide +kernel
private theorem r2594G159 : Budget r2594Packed 2594 r2594Den 2544 16 128 := by decide +kernel
private theorem r2594G160 : Budget r2594Packed 2594 r2594Den 2560 16 93 := by decide +kernel
private theorem r2594G161 : Budget r2594Packed 2594 r2594Den 2576 16 212 := by decide +kernel
private theorem r2594G162 : Budget r2594Packed 2594 r2594Den 2592 16 368 := by decide +kernel
private theorem r2594G163 : Budget r2594Packed 2594 r2594Den 2608 16 232 := by decide +kernel
private theorem r2594G164 : Budget r2594Packed 2594 r2594Den 2624 16 327 := by decide +kernel
private theorem r2594G165 : Budget r2594Packed 2594 r2594Den 2640 16 335 := by decide +kernel
private theorem r2594G166 : Budget r2594Packed 2594 r2594Den 2656 16 378 := by decide +kernel
private theorem r2594G167 : Budget r2594Packed 2594 r2594Den 2672 16 799 := by decide +kernel
private theorem r2594G168 : Budget r2594Packed 2594 r2594Den 2688 16 20 := by decide +kernel
private theorem r2594G169 : Budget r2594Packed 2594 r2594Den 2704 4 0 := by decide +kernel
private theorem r2594S2304N32 : Budget r2594Packed 2594 r2594Den 2304 32 2 := @join r2594Packed 2594 r2594Den 2304 16 16 1 1 r2594G144 r2594G145
private theorem r2594S2336N32 : Budget r2594Packed 2594 r2594Den 2336 32 2 := @join r2594Packed 2594 r2594Den 2336 16 16 1 1 r2594G146 r2594G147
private theorem r2594S2368N32 : Budget r2594Packed 2594 r2594Den 2368 32 142 := @join r2594Packed 2594 r2594Den 2368 16 16 6 136 r2594G148 r2594G149
private theorem r2594S2400N32 : Budget r2594Packed 2594 r2594Den 2400 32 184 := @join r2594Packed 2594 r2594Den 2400 16 16 133 51 r2594G150 r2594G151
private theorem r2594S2432N32 : Budget r2594Packed 2594 r2594Den 2432 32 138 := @join r2594Packed 2594 r2594Den 2432 16 16 53 85 r2594G152 r2594G153
private theorem r2594S2464N32 : Budget r2594Packed 2594 r2594Den 2464 32 137 := @join r2594Packed 2594 r2594Den 2464 16 16 46 91 r2594G154 r2594G155
private theorem r2594S2496N32 : Budget r2594Packed 2594 r2594Den 2496 32 219 := @join r2594Packed 2594 r2594Den 2496 16 16 110 109 r2594G156 r2594G157
private theorem r2594S2528N32 : Budget r2594Packed 2594 r2594Den 2528 32 215 := @join r2594Packed 2594 r2594Den 2528 16 16 87 128 r2594G158 r2594G159
private theorem r2594S2560N32 : Budget r2594Packed 2594 r2594Den 2560 32 305 := @join r2594Packed 2594 r2594Den 2560 16 16 93 212 r2594G160 r2594G161
private theorem r2594S2592N32 : Budget r2594Packed 2594 r2594Den 2592 32 600 := @join r2594Packed 2594 r2594Den 2592 16 16 368 232 r2594G162 r2594G163
private theorem r2594S2624N32 : Budget r2594Packed 2594 r2594Den 2624 32 662 := @join r2594Packed 2594 r2594Den 2624 16 16 327 335 r2594G164 r2594G165
private theorem r2594S2656N32 : Budget r2594Packed 2594 r2594Den 2656 32 1177 := @join r2594Packed 2594 r2594Den 2656 16 16 378 799 r2594G166 r2594G167
private theorem r2594S2688N20 : Budget r2594Packed 2594 r2594Den 2688 20 20 := @join r2594Packed 2594 r2594Den 2688 16 4 20 0 r2594G168 r2594G169
private theorem r2594S2304N64 : Budget r2594Packed 2594 r2594Den 2304 64 4 := @join r2594Packed 2594 r2594Den 2304 32 32 2 2 r2594S2304N32 r2594S2336N32
private theorem r2594S2368N64 : Budget r2594Packed 2594 r2594Den 2368 64 326 := @join r2594Packed 2594 r2594Den 2368 32 32 142 184 r2594S2368N32 r2594S2400N32
private theorem r2594S2432N64 : Budget r2594Packed 2594 r2594Den 2432 64 275 := @join r2594Packed 2594 r2594Den 2432 32 32 138 137 r2594S2432N32 r2594S2464N32
private theorem r2594S2496N64 : Budget r2594Packed 2594 r2594Den 2496 64 434 := @join r2594Packed 2594 r2594Den 2496 32 32 219 215 r2594S2496N32 r2594S2528N32
private theorem r2594S2560N64 : Budget r2594Packed 2594 r2594Den 2560 64 905 := @join r2594Packed 2594 r2594Den 2560 32 32 305 600 r2594S2560N32 r2594S2592N32
private theorem r2594S2624N64 : Budget r2594Packed 2594 r2594Den 2624 64 1839 := @join r2594Packed 2594 r2594Den 2624 32 32 662 1177 r2594S2624N32 r2594S2656N32
private theorem r2594S2304N128 : Budget r2594Packed 2594 r2594Den 2304 128 330 := @join r2594Packed 2594 r2594Den 2304 64 64 4 326 r2594S2304N64 r2594S2368N64
private theorem r2594S2432N128 : Budget r2594Packed 2594 r2594Den 2432 128 709 := @join r2594Packed 2594 r2594Den 2432 64 64 275 434 r2594S2432N64 r2594S2496N64
private theorem r2594S2560N128 : Budget r2594Packed 2594 r2594Den 2560 128 2744 := @join r2594Packed 2594 r2594Den 2560 64 64 905 1839 r2594S2560N64 r2594S2624N64
private theorem r2594S2304N256 : Budget r2594Packed 2594 r2594Den 2304 256 1039 := @join r2594Packed 2594 r2594Den 2304 128 128 330 709 r2594S2304N128 r2594S2432N128
private theorem r2594S2560N148 : Budget r2594Packed 2594 r2594Den 2560 148 2764 := @join r2594Packed 2594 r2594Den 2560 128 20 2744 20 r2594S2560N128 r2594S2688N20
private theorem r2594S2304N404 : Budget r2594Packed 2594 r2594Den 2304 404 3803 := @join r2594Packed 2594 r2594Den 2304 256 148 1039 2764 r2594S2304N256 r2594S2560N148
theorem r2594Part3 : Budget r2594Packed 2594 r2594Den 2304 404 3803 := r2594S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
